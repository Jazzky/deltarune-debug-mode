function _dkeybind_keyboard_pressed(arg0, arg1)
{
	var _key = arg0;
	var _method = arg1;

	var res = false;

	if (_method == "pressed") {
		res = keyboard_check_pressed(_key);
	}
	else if (_method == "held") {
		res = keyboard_check_direct(_key);
	}
	else if (_method == "released") {
		res = keyboard_check_released(_key);
	}

	return (res);
}

function _dkeybind_mouse_pressed(arg0, arg1)
{
	var _key = arg0;
	var _method = arg1;

	var res = false;
	if (_method == "pressed") {
		res = mouse_check_button_pressed(_key);
	}
	else if (_method == "held") {
		res = mouse_check_button(_key);
	}
	else if (_method == "released") {
		res = mouse_check_button_released(_key);
	}

	return (res);
}

function _dkeybind_simple_pressed(arg0)
{
	var keybind = arg0;

	var nb_keys = array_length(keybind);
	if (nb_keys == 0)
		return (false);

	for (var i = 0; i < nb_keys; i++) {
		var node = keybind[i];

		var _key = node[0];
		var _method = node[1];
		var _control = node[2];

		var _pressed = false;
		if (_control == "keyboard" || _control == "key") {
			_pressed = _dkeybind_keyboard_pressed(_key, _method);
		}
		if (_control == "mouse") {
			_pressed = _dkeybind_mouse_pressed(_key, _method);
		}

		if (!_pressed)
			return (false);
	}
	return (true);
}
