function dkeybind_update()
{
	var map = global.dmode_keybinds;
	var all_keybinds = ds_map_find_value(map, "all");
	var nb_keybinds = array_length(all_keybinds);

	var longest_keybind_len = -1;
	var pressed_keybinds = [];

	for (var i = 0; i < nb_keybinds; i++) {
		var keybind = all_keybinds[i];

		var keybind_id = keybind[0];
		var key_nodes = keybind[1];

		ds_map_set(map, keybind_id, 0);
		var _pressed = _dkeybind_simple_pressed(key_nodes);
		if (!_pressed)
			continue;

		var nb_keys = array_length(key_nodes);
		if (nb_keys == 0) // just in case
			continue;

		if (nb_keys >= longest_keybind_len) {
			array_push(pressed_keybinds, [keybind_id, nb_keys]);
			longest_keybind_len = nb_keys;
		}
	}

	var nb_pressed = array_length(pressed_keybinds);
	for (var i = 0; i < nb_pressed; i++) {
		var keybind = pressed_keybinds[i];

		var keybind_id = keybind[0];
		var nb_keys = keybind[1];

		if (nb_keys >= longest_keybind_len)
			ds_map_set(map, keybind_id, 1);
	}
}
