var str = string_upper(argument0);

var str_len = string_length(str);
if (str_len == 0)
	return (0);

if (str_len == 1) {
	var keycode = ord(str);
	return (keycode);
}

if (dutils_isuint(str)) {
	return (real(str));
}

str = string_lower(str);
switch (str)
{
	case "left":
		return (vk_left);

	case "right":
		return (vk_right);

	case "up":
		return (vk_up);

	case "down":
		return (vk_down);

	case "enter":
		return (vk_enter);

	case "escape":
		return (vk_espace);

	case "space":
		return (vk_space);

	case "shift":
		return (vk_shift);

	case "ctrl":
	case "control":
		return (vk_control);

	case "alt":
		return (vk_alt);

	case "back":
	case "backspace":
		return (vk_backspace);

	case "tab":
		return (vk_tab);

	case "home":
		return (vk_home);

	case "end":
		return (vk_end);

	case "del":
	case "delete":
		return (vk_delete);

	case "insert":
		return (vk_insert);

	case "mouse_left":
		return (mb_left);

	case "mouse_right":
		return (mb_right);

	case "mouse_middle":
		return (mb_middle);

	case "f1":
		return (vk_f1);
	case "f2":
		return (vk_f2);
	case "f3":
		return (vk_f3);
	case "f4":
		return (vk_f4);
	case "f5":
		return (vk_f5);
	case "f6":
		return (vk_f6);
	case "f7":
		return (vk_f7);
	case "f8":
		return (vk_f8);
	case "f9":
		return (vk_f9);
	case "f10":
		return (vk_f10);
	case "f11":
		return (vk_f11);
	case "f12":
		return (vk_f12);
}

return (0);
