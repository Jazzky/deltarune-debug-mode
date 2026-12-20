dconsole_active = false;
dinput_text = "";

dconsole_history = [];
dconsole_log = [];
dconsole_cmd_count = 0;

dconsole_height = 200;
dconsole_max_lines = floor((dconsole_height - 65) / 20) + 1;

draw_blink = true;
blink_timer = 0;
sel_history_count = 0;
dconsole_scroll = 0;

deactivate_menu = function(arg0=0)
{
	if (dconsole_active == false)
		exit;

	global.interact = arg0;
	dconsole_active = false;
	dutils_toggle_kb(false);
	io_clear();
}

init_history_slot = function()
{
	dinput_text = "";
	dutils_set_kb_text(dinput_text);
	dconsole_history[dconsole_cmd_count] = dinput_text;
}

exec_command = function()
{
	if (dinput_text == "")
		exit;

	array_push(dconsole_log, dconsole_prefix + dinput_text);
	dconsole_history[dconsole_cmd_count++] = dinput_text;
	
	dconsole_exec(dinput_text);

	init_history_slot();
	sel_history_count = dconsole_cmd_count;
	reset_blink();
}

reset_blink = function()
{
	draw_blink = true;
	blink_timer = 0;
}

init_history_slot();
