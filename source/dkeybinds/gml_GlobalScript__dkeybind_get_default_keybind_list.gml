function _dkeybind_get_default_keybind_list()
{
	var keybind_lst = [
		[
			"toggle_dmode", "f10"
		],
		[
			"toggle_dmenu", "D"
		],
		[
			"toggle_dconsole", "f5"
		],
		[
			"toggle_godmode", "G"
		],
		[
			"toggle_noclip", "mouse_right held", "gameplay"
		],
		[
			"toggle_debugxy", "mouse_middle", "gameplay"
		],


		[
			"load_save", "L"
		],
		[
			"save_game", "S", "gameplay"
		],
		[
			"heal_team", "H", "gameplay"
		],

		[
			"reload_room", "R"
		],
		[
			"restart_game", "backspace R"
		],
		[
			"chapter_select", "alt backspace R"
		],
		[
			"goto_next_room", "insert", "gameplay"
		],
		[
			"goto_prev_room", "delete", "gameplay"
		],

		[
			"toggle_fps", "O"
		],
		[
			"toggle_1fps", "P", "gameplay"
		],
		[
			"toggle_fastfps", "192"
		],
		[
			"mute_game", "M"
		],
		[
			"restart_audio", "shift M", "gameplay"
		],

		[
			"maxtp", "T", "gameplay"
		],
		[
			"skip_turn", "V", "gameplay"
		],
		[
			"end_fight", "W", "gameplay"
		],
		[
			"end_fight_spare", "shift W", "gameplay"
		],
		[
			"pause_dialogues", "alt P"
		],

		[
			"skip_device_contact", "backspace", "gameplay"
		]
	];

	return (keybind_lst);
}
