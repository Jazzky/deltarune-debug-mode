function _dcmd_keybind_get_arg_type(arg0)
{
	var arg = arg0;

	if (arg == "pressed" || arg == "held" || arg == "released")
		return ("method");
	if (arg == "keyboard" || arg == "key" || arg == "mouse")
		return ("control");
	return ("key");
}

function _dcmd_keybind_fill_node(arg0, arg1)
{
	var cur_node = arg0;
	var last_key = arg1;

	if (cur_node[1] == undefined)
		cur_node[1] = (last_key) ? "pressed" : "held";

	if (cur_node[2] == undefined)
		cur_node[2] = "keyboard";

	return (cur_node);
}

function _dcmd_keybind_is_mouse_key(arg0)
{
	var str = arg0;

	switch (str) {
		case "mouse_left":
		case "mouse_right":
		case "mouse_middle":
			return (true);
	}
	return (false);
}

function _dcmd_keybind_parse_keys(argc, argv)
{
	var all_keys = [];
	var key_index = 0;

	var cur_node = array_create(3, undefined);
	for (var i = 2; i < argc; i++) {
		var arg = argv[i];
		var arg_type = _dcmd_keybind_get_arg_type(arg);

		if (arg_type == "method") {
			cur_node[1] = arg;
			continue;
		}
		if (arg_type == "control") {
			cur_node[2] = arg;
			continue;
		}

		var keycode = dutils_str_to_keycode(arg);
		if (cur_node[2] == undefined && _dcmd_keybind_is_mouse_key(arg))
			cur_node[2] = "mouse";

		if (cur_node[0] == undefined) {
			cur_node[0] = keycode;
			continue;
		}

		cur_node = _dcmd_keybind_fill_node(cur_node, false);
		all_keys[key_index++] = cur_node;
		cur_node = array_create(3, undefined);
		cur_node[0] = keycode;
	}

	if (cur_node[0] != undefined) {
		cur_node = _dcmd_keybind_fill_node(cur_node, true);
		all_keys[key_index++] = cur_node;
	}
	return (all_keys);
}

function dcmd_keybind_add(argc, argv, flags)
{
	if (argc <= 2)
		return (1);

	var keybind_id = argv[1];
	var keybind_data = _dcmd_keybind_parse_keys(argc, argv);
	var context = "all";

	if (dcmd_fused(flags, "context"))
		context = dcmd_get_flag(flags, "context");

	var map = global.dmode_keybinds;
	var all_keybinds = ds_map_find_value(map, "all");
	var map_value = [keybind_id, keybind_data, context];

	if (!ds_map_exists(map, keybind_id))
	{
		array_push(all_keybinds, map_value);
	}
	else
	{
		var nb_keybinds = array_length(all_keybinds);
		for (var i = 0; i < nb_keybinds; i++) {
			var keybind = all_keybinds[i];

			if (keybind[0] != keybind_id)
				continue;

			keybind[1] = keybind_data;
			all_keybinds[i] = keybind;
			break;
		}
	}

	ds_map_set(map, "all", all_keybinds);
	ds_map_set(map, keybind_id, 0);

	if (!dcmd_fused(flags, "nosave")) {
		scr_debug_print("Saving...");
		dconsole_exec("keybind_save");
	}

	return (0);
}
