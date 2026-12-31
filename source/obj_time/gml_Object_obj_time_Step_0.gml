if (!variable_global_exists("dtime")) {
	global.dtime = 0;
}

global.dtime++;
dkeybind_update();

// Debug mode activation
if (dkeybind_pressed("toggle_dmode"))
{
    global.debug = !global.debug;
    
    if (global.debug)
        scr_debug_print(dstr("Debug Mode activated!", "Mode Debug activé !"));
    else
        scr_debug_print(dstr("Debug Mode deactivated!", "Mode Debug désactivé !"), true);
}


// QOL keybinds
if (scr_debug() && !dutils_reading_kb())
{
    if (dkeybind_pressed("toggle_godmode"))
    {
		global.dgodmode = !global.dgodmode;

        if (global.dgodmode)
			scr_debug_print(dstr("Godmode enabled", "Godmode activé"));
		else
			scr_debug_print(dstr("Godmode disabled", "Godmode désactivé"));
    }
    
    if (dkeybind_pressed("heal_team")) {
        scr_debug_fullheal();
        scr_debug_print(dstr("HP fully restored", "PV restaurés"));
    }
    
    if (dkeybind_pressed("load_save")) {
        scr_load();
	}

    if (dkeybind_pressed("save_game")) {
        instance_create(0, 0, obj_savemenu);
	}

	if (dkeybind_pressed("reload_room")) {
		audio_stop_all();
		global.interact = 0;
		room_restart();
	}

	if (dkeybind_pressed("restart_game")) {
		game_restart_true();
	}

	if (dkeybind_pressed("chapter_select")) {
		scr_chapterswitch(0);
	}

	if (dkeybind_pressed("pause_dialogues")) {
		global.dpause_dialog = !global.dpause_dialog;
		if (global.dpause_dialog) {
			scr_debug_print(dstr(
				"Dialog autoskip disabled",
				"Autoskip des dialogues désactivé"
			));
		}
		else {
			scr_debug_print(dstr(
				"Dialog autoskip enabled (default)",
				"Autoskip des dialogues activé (par défault)"
			));
		}
	}
}


// Audio stuff
if (scr_debug() && !dutils_reading_kb())
{
	if (dkeybind_pressed("mute_game")) {
		var _old = audio_get_master_gain(0);
		audio_set_master_gain(0, (_old == 0) ? 1 : 0);
	}

	if (dkeybind_pressed("restart_audio")) {
		audio_stop_all();
	}
}


// Room changer keys
if (scr_debug() && !dutils_reading_kb())
{
	if (dkeybind_pressed("goto_next_room"))
		room_goto_next();
	if (dkeybind_pressed("goto_prev_room"))
		room_goto_previous();
}


// Speed related keybinds
if (scr_debug() && !dutils_reading_kb())
{
	var old_speed = global.fps_speed;
	var new_speed = old_speed;

    if (dkeybind_pressed("toggle_1fps"))
    {
		new_speed = 30;
		if (old_speed == 30)
			new_speed = 1;
    }

	if (dkeybind_pressed("toggle_fastfps"))
	{
		new_speed = 30;
		if (old_speed == 30)
			new_speed = 150 - (140 * keyboard_check(vk_control));
	}

    if (dkeybind_pressed("toggle_fps"))
    {
		new_speed = 30;
		if (old_speed == 30)
			new_speed = 60;
		else if (old_speed == 60)
			new_speed = 120;
    }

	if (new_speed != old_speed) {
		scr_debug_print(dstr("FPS to ", "FPS à ") + string(new_speed));
		global.fps_speed = new_speed;
	}
}
room_speed = global.fps_speed;


// Mouse stuff
if (scr_debug() && !dutils_reading_kb())
{
	if (dkeybind_pressed("toggle_debugxy") && global.chapter != 1)
		instance_create(0, 0, obj_debug_xy);
}
