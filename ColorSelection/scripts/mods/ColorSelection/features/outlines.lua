local mod = get_mod("ColorSelection")
local Shared = mod._shared

local _get_player_account_id = Shared._get_player_account_id
local _get_player_slot = Shared._get_player_slot
local _is_player_valid = Shared._is_player_valid
local _set_vector3_for_materials = Shared._set_vector3_for_materials
local get_color_for_account_id = Shared.get_color_for_account_id
local pcall_safe = Shared.pcall_safe
local settings = Shared.settings

local function _is_dog_breed(breed)
	local name = breed.name
	return breed.breed_type == "companion"
		or (name and (string.find(name, "dog", 1, true) or string.find(name, "mastiff", 1, true))) and true
		or false
end

local function _classify_non_player(unit, extension)
	local ext = ScriptUnit.has_extension(unit, "unit_data_system")
	local breed = ext and ext.breed and ext:breed()
	if not breed then
		return nil
	end
	if _is_dog_breed(breed) then
		extension._cs_kind = "dog"
	elseif breed.breed_type ~= "player" then
		extension._cs_kind = "other"
	end
	return extension._cs_kind
end

local function _find_dog_owner(pm, unit)
	local players = pm:players()
	if not players then
		return nil
	end
	for _, p in pairs(players) do
		local p_unit = p.player_unit
		if p_unit and ALIVE[p_unit] then
			local spawner_ext = ScriptUnit.has_extension(p_unit, "companion_spawner_system")
			local spawned = spawner_ext and spawner_ext._spawned_units
			if spawned then
				for i = 1, #spawned do
					if spawned[i] == unit then
						return p
					end
				end
			end
		end
	end
	return nil
end

local COMPANION_OUTLINES = {
	owned_companion = true,
	allied_companion = true,
}

local po_states, po_pending, frame_t

local function _set_settings_color(extension, name, r, g, b)
	local own = extension._cs_settings
	if not own then
		local shared = extension.settings
		own = setmetatable({}, { __index = shared })
		extension._cs_settings, extension._cs_shared_settings = own, shared
		extension.settings = own
	end
	local entry = rawget(own, name)
	if not entry then
		entry = setmetatable({ color = {} }, { __index = extension._cs_shared_settings[name] })
		own[name] = entry
	end
	local c = entry.color
	c[1], c[2], c[3] = r / 255, g / 255, b / 255
end

local function _restore_settings(extension)
	local own, shared = extension._cs_settings, extension._cs_shared_settings
	if not own then
		return
	end
	local outlines = extension.outlines
	for i = 1, #outlines do
		local outline = outlines[i]
		local entry = rawget(own, outline.name)
		if entry and outline.color == entry.color then
			local setting = shared[outline.name]
			outline.color = setting and setting.color
		end
	end
	extension.settings = shared
	extension._cs_settings, extension._cs_shared_settings = nil, nil
end

local function _apply_outline_color(unit, extension, owner, is_player)
	local outlines = extension.outlines
	local top_outline = outlines[1]
	if not top_outline then
		return
	end

	if extension._cs_checked_top ~= top_outline then
		extension._cs_checked_top = top_outline
		local name = top_outline.name
		extension._cs_recolor = name ~= nil
				and (COMPANION_OUTLINES[name] or string.find(name, "default_", 1, true) == 1)
			or false
	end
	if not extension._cs_recolor then
		extension._cs_top = nil
		return
	end

	local color =
		get_color_for_account_id(pcall_safe(_get_player_account_id, owner), pcall_safe(_get_player_slot, owner))
	if not color then
		return
	end

	local r, g, b, count = color[2], color[3], color[4], #outlines
	local visible_layers = extension.visible_material_layers
	local po_state = po_states and po_states[unit]
	local po_queued = po_pending and po_pending[unit]
	if
		extension._cs_top == top_outline
		and extension._cs_count == count
		and extension._cs_r == r
		and extension._cs_g == g
		and extension._cs_b == b
		and extension._cs_visible == visible_layers
		and extension._cs_po_state == po_state
		and extension._cs_po_queued == po_queued
	then
		return
	end
	extension._cs_visible = visible_layers
	extension._cs_po_state, extension._cs_po_queued = po_state, po_queued
	extension._cs_top, extension._cs_count, extension._cs_r, extension._cs_g, extension._cs_b =
		top_outline, count, r, g, b
	if is_player then
		_set_settings_color(extension, top_outline.name, r, g, b)
		extension._oc_refresh_t = frame_t
	end
	Unit.set_vector3_for_materials(unit, "outline_color", Vector3(r / 255, g / 255, b / 255), true)
end

local function _clear_outline_cache(extension)
	extension._cs_top, extension._cs_count, extension._cs_r, extension._cs_g, extension._cs_b = nil, nil, nil, nil, nil
	extension._cs_po_state, extension._cs_po_queued = nil, nil
	extension._cs_owner = nil
	extension._cs_visible = nil
end

local function reset_character_outlines()
	local extension_manager = Managers and Managers.state and Managers.state.extension
	if not extension_manager then
		return
	end

	local outline_system = extension_manager:system("outline_system")
	if not outline_system or not outline_system._unit_extension_data then
		return
	end

	local pm = Managers.player
	local default_outline_color = Vector3(163 / 255, 255 / 255, 185 / 255)
	for unit, extension in pairs(outline_system._unit_extension_data) do
		_clear_outline_cache(extension)
		_restore_settings(extension)
		local kind = extension._cs_kind
		local is_player = kind ~= "other" and kind ~= "dog" and pm and pm:player_by_unit(unit)
		if is_player or kind == "dog" or (not kind and _classify_non_player(unit, extension) == "dog") then
			pcall_safe(_set_vector3_for_materials, unit, "outline_color", default_outline_color, true)
		end
	end
end

mod:hook_safe("OutlineSystem", "_hide_outline", function(_, _, extension)
	if extension then
		extension._cs_top = nil
	end
end)

mod:hook_safe("OutlineSystem", "update", function(self, _, _, t)
	if not mod:is_enabled() then
		return
	end
	local color_players, color_dogs = settings.color_outlines, settings.color_dog_outlines
	if not color_players and not color_dogs then
		return
	end
	if self._total_num_outlines == 0 then
		return
	end
	if self._visible == false then
		return
	end

	local pm = Managers and Managers.player
	if not pm then
		return
	end

	local po = rawget(_G, "PlayerOutlines")
	po_states = po and po._unit_outline_state
	po_pending = po and po._body_color_pending
	frame_t = t

	for unit, extension in pairs(self._unit_extension_data) do
		local kind = extension._cs_kind
		if kind ~= "other" and extension.outlines[1] then
			if kind == "dog" then
				if color_dogs then
					local owner = extension._cs_owner
					if not _is_player_valid(owner) then
						owner = _find_dog_owner(pm, unit)
						extension._cs_owner = owner
					end
					if owner then
						_apply_outline_color(unit, extension, owner)
					end
				end
			else
				local player = pm:player_by_unit(unit)
				if player then
					if color_players then
						_apply_outline_color(unit, extension, player, true)
					end
				elseif _classify_non_player(unit, extension) == "dog" and color_dogs then
					local owner = _find_dog_owner(pm, unit)
					extension._cs_owner = owner
					if owner then
						_apply_outline_color(unit, extension, owner)
					end
				end
			end
		end
	end
end)

Shared.reset_character_outlines = reset_character_outlines
