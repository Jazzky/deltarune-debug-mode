if (!reading_kb && !back_read_this_frame)
	exit;

back_read_this_frame = false;

function _read_kb_key()
{
	for (var i = 0; i < nb_special_keys; i++) {
		var key = special_keys[i];
		if (!keyboard_check_pressed(key))
			continue;

		return (key);
	}

	if (pressing_special) {
		if (keyboard_check(current_key))
			return (current_key);
	}

	var last_key = keyboard_lastchar;
	if (last_key == vk_nokey) {
		return (undefined);
	}

	return (last_key);
}


var pressed_key = _read_kb_key();
if (pressed_key == current_key)
	update_hold_timer();

set_pressed_key(pressed_key);

if (!reading_kb)
	exit;

if (scr_debug() && keyboard_check_pressed(vk_control))
{
	; // Info stuff for when reading ig
}

if (dkeyboard_check_shortcut())
	exit;

if (!valid_key_input())
	exit;

var is_char = true;
for (var i = 0; i < nb_special_keys; i++) {
	if (pressed_key != special_keys[i])
		continue;

	is_char = false;
	break;
}

if (is_char)
	add_text(chr(pressed_key));

else if (pressed_key == vk_left)
	move_cursor_left();

else if (pressed_key == vk_right)
	move_cursor_right();

else if (pressed_key == vk_backspace || pressed_key == vk_delete)
	erase_cursor();
