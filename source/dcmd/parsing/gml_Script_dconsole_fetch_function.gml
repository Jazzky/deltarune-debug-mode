var cmd = string(argument0);

switch (cmd)
{
	// DEBUG COMMANDS
	case "resetkb":
	case "reset_kb":
		return (dcmd_reset_kb);


	// WARPING COMMANDS
	case "warp":
		return (dcmd_warp);

	case "setteam":
	case "set_team":
		return (dcmd_setteam);


	// RECRUIT COMMANDS
	case "recruit":
		return (dcmd_recruit);

	case "recruitchap":
	case "recruit_chap":
		return (dcmd_recruit_chapter);

	case "recruitall":
	case "recruit_all":
		return (dcmd_recruit_all);

	case "lose":
		return (dcmd_lose);

	case "losechap":
	case "lose_chap":
		return (dcmd_lose_chapter);

	case "loseall":
	case "lose_all":
		return (dcmd_lose_all);


	// SETTERS COMMANDS
	case "setg":
	case "setglobal":
	case "set_global":
		return (dcmd_set_global);

	case "gini":
	case "getini":
	case "get_ini":
		return (dcmd_get_ini_val);

	case "setini":
	case "set_ini":
		return (dcmd_set_ini_val);



	// ITEM COMMANDS
	case "gitem":
	case "giveitem":
	case "give_item":
		return (dcmd_give_item);

	case "garmor":
	case "givearmor":
	case "give_armor":
		return (dcmd_give_armor)

	case "gweapon":
	case "giveweapon":
	case "give_weapon":
		return (dcmd_give_weapon)

	case "gkitem":
	case "gkeyitem":
	case "givekeyitem":
	case "give_key_item":
		return (dcmd_give_key_item)


	// DEBUG SAVES COMMANDS
	case "dload":
	case "loaddsave":
	case "load_dsave":
	case "dsave_load":
		return (dcmd_load_debug_save);

	case "deldsave":
	case "del_dsave":
	case "dsave_del":
	case "delete_dsave":
	case "dsave_delete":
		return (dcmd_delete_debug_save);

	case "dsave":
	case "savedsave":
	case "save_dsave":
	case "dsave_save":
		return (dcmd_save_debug_save);

	case "dsave_export":
	case "export_dsave":
		return (dcmd_export_debug_save);

	case "update_dsave":
	case "dsave_update":
		return (dcmd_update_debug_save);

	// Fight commands
	case "fight":
	case "battle":
		return (dcmd_fight);


	// Keybinds
	case "add_keybind":
	case "keybind_add":
		return (dcmd_keybind_add);

	case "save_keybind":
	case "keybind_save":
		return (dcmd_keybind_save);

	case "load_keybind":
	case "keybind_load":
	case "keybind_load_json":
		return (dcmd_keybind_load_json);
}

return (undefined);
