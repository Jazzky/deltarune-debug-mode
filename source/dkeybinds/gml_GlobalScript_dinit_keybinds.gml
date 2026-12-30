function dinit_keybinds(arg0="dmode_keys.json")
{
	var json_file = arg0;
	var mapname = "dmode_keybinds";

	if (variable_global_exists(mapname)) {
		ds_map_destroy(variable_global_get(mapname));
	}

	var map = ds_map_create();
	variable_global_set(mapname, map);
	ds_map_set(map, "all", []);

	var base_keybind_lst = _dkeybind_get_default_keybind_list();
	var nb_keybind = array_length(base_keybind_lst);

	for (var i = 0; i < nb_keybind; i++) {
		var keybind_instr = base_keybind_lst[i];

		var keybind_id = keybind_instr[0];
		var keybind_keys = keybind_instr[1];

		var cmd = "keybind_add --nosave " + keybind_id + " " + keybind_keys;
		dconsole_exec(cmd);
	}

	if (file_exists(json_file))
		dconsole_exec("keybind_load --nosave " + json_file);

	dconsole_exec("keybind_save \"" + json_file + "\"");
}
