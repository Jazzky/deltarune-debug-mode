var key = argument0;

if ((key >= ord("A") && key <= ord("Z")) ||
	(key >= ord("0") && key <= ord("9"))) {
	return (chr(key));
}

switch (key)
{
	case vk_left:
		return ("left");

	case vk_right:
		return ("right");

	case vk_up:
		return ("up");

	case vk_down:
		return ("down");

	case vk_enter:
		return ("enter");

	case vk_escape:
		return ("espace");

	case vk_space:
		return ("space");

	case vk_shift:
		return ("shift");

	case vk_control:
		return ("control");

	case vk_alt:
		return ("alt");

	case vk_backspace:
		return ("backspace");

	case vk_tab:
		return ("tab");

	case vk_home:
		return ("home");

	case vk_end:
		return ("end");

	case vk_delete:
		return ("delete");

	case vk_insert:
		return ("insert");

	case mb_left:
		return ("mouse_left");

	case mb_right:
		return ("mouse_right");

	case mb_middle:
		return ("mouse_middle");

	case vk_f1:
		return ("f1");
	case vk_f2:
		return ("f2");
	case vk_f3:
		return ("f3");
	case vk_f4:
		return ("f4");
	case vk_f5:
		return ("f5");
	case vk_f6:
		return ("f6");
	case vk_f7:
		return ("f7");
	case vk_f8:
		return ("f8");
	case vk_f9:
		return ("f9");
	case vk_f10:
		return ("f10");
	case vk_f11:
		return ("f11");
	case vk_f12:
		return ("f12");
}

return (undefined);
