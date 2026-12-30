function dinit_debug_mode()
{
	if (variable_global_exists("debug_init"))
		exit;

	global.debug_init = true
	global.debug = 1;

	global.dlang = "en";
	global.dgodmode = 0;
	global.fps_speed = 30;
	global.dpause_dialog = 1;
	global.dprint_errors = true;

	if (global.chapter == 3)
	{
		global.chemg_show_room = 1;
		global.chemg_show_val = 1;
	}

	global.dfight_opt_target_all = false;

	dinit_commands();
	dinit_keybinds();
	instance_create(0, 0, obj_dkeyboard_system);

    instance_create_depth(0, 0, dutils_get_debug_depth("dconsole"), obj_dconsole_system);
    instance_create_depth(0, 0, dutils_get_debug_depth("dmenu"), obj_dmenu_system);
}
