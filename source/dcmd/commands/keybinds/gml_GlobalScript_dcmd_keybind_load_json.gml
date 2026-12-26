function _dcmd_keybind_get_json_keynode(arg0)
{
	var keynode = arg0;
	var nb_keynode_info = ds_list_size(keynode);

	var res = "";
	for (var j = 0; j < nb_keynode_info; j++) {
		res += string(ds_list_find_value(keynode, j)) + " ";
	}
	return (res);
}

function dcmd_keybind_load_json(argc, argv, flags)
{
	if (argc == 1)
		return (1);

	var json_file = argv[1];
	if (!file_exists(json_file))
		return (1);

	var json = json_decode(dutils_read_file(json_file));
	var _key = ds_map_find_first(json);
	while (_key != undefined) {
		var keynode_lst = ds_map_find_value(json, _key);
		var nb_keys = ds_list_size(keynode_lst);

		var argv_str = "";
		for (var i = 0; i < nb_keys; i++) {
			argv_str += _dcmd_keybind_get_json_keynode(
				ds_list_find_value(keynode_lst, i)
			);
		}

		var cmd = "keybind_add --nosave " + _key + " " + argv_str;
		scr_debug_print("Executing |" + cmd + "|");
		dconsole_exec(cmd);
		_key = ds_map_find_next(json, _key);
	}
	return (0);
}
