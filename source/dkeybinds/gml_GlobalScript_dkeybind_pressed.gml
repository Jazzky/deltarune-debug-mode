function dkeybind_pressed(arg0)
{
	var keybind_id = arg0;

	var pressed = ds_map_find_value(global.dmode_keybinds, keybind_id);
	if (pressed == 1 || pressed == true)
		return (true);
	return (false);
}
