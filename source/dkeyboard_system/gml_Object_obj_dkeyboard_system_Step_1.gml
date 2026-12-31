if (!reading_kb && !back_read_this_frame) {
	set_pressed_key(undefined);
	exit;
}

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

	var keyboard_strlen = string_length(keyboard_string);
	if (keyboard_strlen == 0) {
		return (undefined);
	}

	var newchar = ord(string_char_at(keyboard_string, 1));
	return (newchar);
}


var pressed_key = _read_kb_key();

var _typed = keyboard_string;
keyboard_string = "";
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

if (_typed != "") {
	add_text(_typed);
	exit;
}

if (!valid_key_input())
	exit;

var is_char = true;
for (var i = 0; i < nb_special_keys; i++) {
	if (pressed_key != special_keys[i])
		continue;

	is_char = false;
	break;
}

if (is_char) {
	; // added at _typed
}

else if (pressed_key == vk_left)
	move_cursor_left();

else if (pressed_key == vk_right)
	move_cursor_right();

else if (pressed_key == vk_backspace || pressed_key == vk_delete)
	erase_cursor();
