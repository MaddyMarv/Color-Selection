local loc = {
	mod_name = {
		en = "Color Selection",
	},
	mod_description = {
		en = "Set custom HUD colors for player slots, bots, or character classes.",
	},

	general_settings = {
		en = "General",
	},
	slot_colors_group = {
		en = "Slot Colors",
	},
	class_colors_group = {
		en = "Class Colors",
	},
	debug_mode_group = {
		en = "Debug Mode",
	},

	open_color_customizer_bind = {
		en = "Open Color Menu",
	},
	open_color_customizer_bind_tooltip = {
		en = "Press this key to open the color customization menu where you can edit slot colors and create custom colors for specific players.",
	},
	force_local_slot_1 = {
		en = "Always Use Slot 1 Color for Self",
	},
	force_local_slot_1_tooltip = {
		en = "When enabled, you will always appear in the Slot 1 color on your own screen. When disabled, your color will be determined by your actual server slot (like everyone else).",
	},
	color_by_class = {
		en = "Color by Class",
	},
	color_by_class_tooltip = {
		en = "Override the default slot colors with the player's class (archetype) color. Custom Account ID colors will still take priority.",
	},
	color_outlines = {
		en = "Color Player Outlines",
	},
	color_outlines_tooltip = {
		en = "Color the 3D player outlines (holograms visible through walls) using their customized slot colors. Requires a mod like PlayerOutlines that forces the game to render outlines.",
	},
	color_dog_outlines = {
		en = "Color Cyber-Mastiff Outlines",
	},
	color_dog_outlines_tooltip = {
		en = "Color the outlines of the Arbites Cyber-Mastiff according to its owner's slot color.",
	},
	color_bots = {
		en = "Color Bots",
	},
	color_bots_tooltip = {
		en = "When enabled, bots will use the color specified below. When disabled, they will use the default game color.",
	},
	color_bot_names = {
		en = "Color Bot Names",
	},
	color_bot_names_tooltip = {
		en = "Colors bot names on nameplates, not just their class icon.",
	},
	color_local_inside_mission = {
		en = "Color Own Name Inside Missions",
	},
	color_local_inside_mission_tooltip = {
		en = "When enabled, your own name will be colored during missions. When disabled, your name remains vanilla uncolored while icons, UI elements, and outlines are still colored.",
	},
	color_names = {
		en = "Color Other Names Inside Missions",
	},
	color_names_tooltip = {
		en = "When enabled, teammate and other player names are colored during missions. When disabled, their names remain vanilla uncolored while icons, UI elements, and outlines are still colored.",
	},
	color_local_outside_mission = {
		en = "Color Own Name Outside Missions",
	},
	color_local_outside_mission_tooltip = {
		en = "When enabled, your own name and HUD elements show in your custom color in the hub and Mourningstar. When disabled, your own name remains vanilla uncolored outside missions.",
	},
	color_custom_outside_mission = {
		en = "Color Custom Players Outside Missions",
	},
	color_custom_outside_mission_tooltip = {
		en = "When enabled, players you have saved a custom color for (via the Color Menu) will show that color in the hub and Mourningstar. When disabled, custom colors only appear during actual missions.",
	},
	chat_local_name_style = {
		en = "Local Chat Name Style",
	},
	chat_local_name_style_tooltip = {
		en = "Choose how your name appears to yourself in chat.\n'Vanilla' uses the uncolored game default.\n'Colored You' colors the word 'You'.\n'Character Name' uses your character's name.\n'Account Name' uses your account name.",
	},
	chat_style_vanilla = {
		en = "Vanilla (Uncolored 'You')",
	},
	chat_style_colored_you = {
		en = "Colored 'You'",
	},
	chat_style_character = {
		en = "Colored Character Name",
	},
	chat_style_account = {
		en = "Colored Account Name",
	},
	debug_mode = {
		en = "Enable Debug Logging",
	},
	debug_mode_tooltip = {
		en = "When enabled, shows debug messages in console for troubleshooting slot assignments and color mappings. Turn this off for normal gameplay.",
	},

	color_customizer_title = {
		en = "Player Color Customizer",
	},
	player_id_label = {
		en = "Player ID",
	},
	account_id_placeholder = {
		en = "Enter Account ID",
	},
	button_apply = {
		en = "Apply",
	},
	button_save = {
		en = "Save",
	},
	button_close = {
		en = "Close",
	},
	button_reset = {
		en = "Reset",
	},
	button_reset_all = {
		en = "Reset All Players",
	},
	button_reset_all_slots = {
		en = "Reset All Slots",
	},
	button_list_players = {
		en = "List Players",
	},
	button_prev_page = {
		en = "Prev",
	},
	button_next_page = {
		en = "Next",
	},
	copy_account_id_button = {
		en = "Copy Account ID",
	},

	button_slot1 = {
		en = "Slot 1 (You)",
	},
	button_slot2 = {
		en = "Slot 2",
	},
	button_slot3 = {
		en = "Slot 3",
	},
	button_slot4 = {
		en = "Slot 4",
	},
	button_bot = {
		en = "Bot",
	},
	button_veteran = {
		en = "Vet",
	},
	button_zealot = {
		en = "Zea",
	},
	button_psyker = {
		en = "Psy",
	},
	button_ogryn = {
		en = "Ogr",
	},
	button_broker = {
		en = "Scum",
	},
	button_adamant = {
		en = "Arb",
	},
	button_cryptic = {
		en = "Skit",
	},
	button_dauntless = {
		en = "Daun",
	},

	label_red = {
		en = "Red",
	},
	label_green = {
		en = "Green",
	},
	label_blue = {
		en = "Blue",
	},

	players_list_title = {
		en = "Customized Players",
	},
	page_info = {
		en = "Page %d / %d",
	},
	no_customized_players = {
		en = "No customized players",
	},
	error_no_account_id = {
		en = "Please enter an Account ID",
	},
	error_invalid_account_id = {
		en = "Invalid Account ID format (expected UUID)",
	},
	color_applied = {
		en = "Color applied successfully",
	},
	color_saved = {
		en = "Color saved successfully",
	},
	color_reset = {
		en = "Player color reset to slot-based color",
	},
	color_reset_all = {
		en = "All custom player ID colors have been reset",
	},
	slots_reset_all = {
		en = "All slot colors have been reset to defaults",
	},
	account_id_copied = {
		en = "Account ID copied to clipboard",
	},

	slot_color_loaded = {
		en = "Slot {#color(255,255,255)}%s{#reset()} color loaded",
	},
	slot_color_saved = {
		en = "Slot {#color(255,255,255)}%s{#reset()} color saved",
	},
	editing_slot = {
		en = "Editing Slot {#color(255,255,255)}%s{#reset()}",
	},
	slot_color_reset = {
		en = "Slot {#color(255,255,255)}%s{#reset()} color reset to default",
	},
	loc_color_selection_you = {
		en = "You",
	},

	slot1 = {
		en = "Slot 1 (Local Player)",
	},
	slot1_preset = {
		en = "Color Preset",
	},
	slot1_r = {
		en = "Red",
	},
	slot1_g = {
		en = "Green",
	},
	slot1_b = {
		en = "Blue",
	},

	slot2 = {
		en = "Slot 2",
	},
	slot2_preset = {
		en = "Color Preset",
	},
	slot2_r = {
		en = "Red",
	},
	slot2_g = {
		en = "Green",
	},
	slot2_b = {
		en = "Blue",
	},

	slot3 = {
		en = "Slot 3",
	},
	slot3_preset = {
		en = "Color Preset",
	},
	slot3_r = {
		en = "Red",
	},
	slot3_g = {
		en = "Green",
	},
	slot3_b = {
		en = "Blue",
	},

	slot4 = {
		en = "Slot 4",
	},
	slot4_preset = {
		en = "Color Preset",
	},
	slot4_r = {
		en = "Red",
	},
	slot4_g = {
		en = "Green",
	},
	slot4_b = {
		en = "Blue",
	},

	bot = {
		en = "Bot Color",
	},
	bot_preset = {
		en = "Color Preset",
	},
	bot_r = {
		en = "Red",
	},
	bot_g = {
		en = "Green",
	},
	bot_b = {
		en = "Blue",
	},

	veteran = {
		en = "Veteran Color",
	},
	veteran_preset = {
		en = "Color Preset",
	},
	veteran_r = {
		en = "Red",
	},
	veteran_g = {
		en = "Green",
	},
	veteran_b = {
		en = "Blue",
	},

	zealot = {
		en = "Zealot Color",
	},
	zealot_preset = {
		en = "Color Preset",
	},
	zealot_r = {
		en = "Red",
	},
	zealot_g = {
		en = "Green",
	},
	zealot_b = {
		en = "Blue",
	},

	psyker = {
		en = "Psyker Color",
	},
	psyker_preset = {
		en = "Color Preset",
	},
	psyker_r = {
		en = "Red",
	},
	psyker_g = {
		en = "Green",
	},
	psyker_b = {
		en = "Blue",
	},

	ogryn = {
		en = "Ogryn Color",
	},
	ogryn_preset = {
		en = "Color Preset",
	},
	ogryn_r = {
		en = "Red",
	},
	ogryn_g = {
		en = "Green",
	},
	ogryn_b = {
		en = "Blue",
	},

	broker = {
		en = "Hive Scum Color",
	},
	broker_preset = {
		en = "Color Preset",
	},
	broker_r = {
		en = "Red",
	},
	broker_g = {
		en = "Green",
	},
	broker_b = {
		en = "Blue",
	},

	adamant = {
		en = "Arbites Color",
	},
	adamant_preset = {
		en = "Color Preset",
	},
	adamant_r = {
		en = "Red",
	},
	adamant_g = {
		en = "Green",
	},
	adamant_b = {
		en = "Blue",
	},

	cryptic = {
		en = "Skitarii Color",
	},
	cryptic_preset = {
		en = "Color Preset",
	},
	cryptic_r = {
		en = "Red",
	},
	cryptic_g = {
		en = "Green",
	},
	cryptic_b = {
		en = "Blue",
	},

	dauntless = {
		en = "Dauntless Color",
	},
	dauntless_preset = {
		en = "Color Preset",
	},
	dauntless_r = {
		en = "Red",
	},
	dauntless_g = {
		en = "Green",
	},
	dauntless_b = {
		en = "Blue",
	},
}

local default_slot_colors = {
	{ r = 226, g = 210, b = 117 },
	{ r = 180, g = 88, b = 108 },
	{ r = 84, g = 172, b = 121 },
	{ r = 126, g = 153, b = 230 },
	{ r = 128, g = 128, b = 128 },
}

for slot = 1, 4 do
	local c = default_slot_colors[slot]
	local text = string.format("{#color(%s,%s,%s)}Default{#reset()}", c.r, c.g, c.b)
	loc["default_slot" .. slot] = {
		en = text,
	}
end

local bot_c = default_slot_colors[5]
loc.default_bot = {
	en = string.format("{#color(%s,%s,%s)}Default{#reset()}", bot_c.r, bot_c.g, bot_c.b),
}

local default_class_colors = {
	veteran = { r = 84, g = 172, b = 121 },
	zealot = { r = 180, g = 88, b = 108 },
	psyker = { r = 126, g = 153, b = 230 },
	ogryn = { r = 226, g = 210, b = 117 },
	broker = { r = 217, g = 104, b = 41 },
	adamant = { r = 138, g = 43, b = 226 },
	cryptic = { r = 32, g = 178, b = 170 },
	dauntless = { r = 255, g = 105, b = 180 },
}

for class_name, c in pairs(default_class_colors) do
	loc["default_" .. class_name] = {
		en = string.format("{#color(%s,%s,%s)}Default{#reset()}", c.r, c.g, c.b),
	}
end

loc.default = {
	en = "Default",
}

for _, color_name in ipairs(Color.list) do
	local c = Color[color_name](255, true)
	local text = string.format("{#color(%s,%s,%s)}%s{#reset()}", c[2], c[3], c[4], string.gsub(color_name, "_", " "))
	loc[color_name] = {
		en = text,
	}
end

return loc
