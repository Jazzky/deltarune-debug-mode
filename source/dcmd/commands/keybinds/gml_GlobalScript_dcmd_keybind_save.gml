function _dcmd_kb_apply_ind(arg0)
{
	var indent_level = arg0;

	var str = "";
	for (var i = 0; i < indent_level; i++)
		str += "\t";
	return (str);
}

function _dcmd_kb_get_keystr(arg0)
{
	var key = arg0;
	var key_char = dutils_keycode_to_str(key);

	if (key_char == undefined)
		return (string(key));

	return ("\"" + key_char + "\"");
}

function dcmd_keybind_save(argc, argv, flags)
{
	var filename = "dmode_keys.json";

	if (argc == 2) {
		var _try_name = argv[1];
		if (directory_exists(_try_name))
			filename = _try_name + "/" + filename;
		else
			filename = _try_name;
	}

	
	var keybinds = ds_map_find_value(global.dmode_keybinds, "all");
	var nb_keybinds = array_length(keybinds);

	var file_output = "{\n";
	var indent = 1;
	for (var i = 0; i < nb_keybinds; i++) {
		var keybind = keybinds[i];

		var k_id = keybind[0];
		var keys = keybind[1];

		file_output += _dcmd_kb_apply_ind(indent);
		file_output += "\"" + k_id + "\": [\n";

		indent++;
		var nb_keys = array_length(keys);
		for (var j = 0; j < nb_keys; j++) {
			var keynode = keys[j];
			file_output += _dcmd_kb_apply_ind(indent);
			file_output += "[ ";

			file_output += _dcmd_kb_get_keystr(keynode[0]) + ", ";
			file_output += "\"" + string(keynode[1]) + "\", ";
			file_output += "\"" + string(keynode[2]) + "\"";

			file_output += " ]";
			if (j != (nb_keys - 1))
				file_output += ",";
			file_output += "\n";
		}
		indent--;

		file_output += _dcmd_kb_apply_ind(indent);
		file_output += "]";
		if (i != (nb_keybinds - 1))
			file_output += ",";
		file_output += "\n";
	}
	file_output += "}";

	dutils_write_file(filename, file_output);
	return (0);
}
