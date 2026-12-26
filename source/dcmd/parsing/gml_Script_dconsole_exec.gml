var cmd_str = argument0;

var argv = dconsole_parse_cmd(cmd_str);
if (argv == undefined) {
	return (-1);
}

var command;

if (darray_length(argv) == 0)
{
	scr_debug_print("FIXME jsp");
	return (-1);
}

command = dconsole_fetch_function(argv[0]);
if (command == undefined) {
	scr_debug_print("Error: unknown command '" + argv[0] + "'");
	return (1);
}

var flags = dcmd_get_argv_flags(argv);
argv = dcmd_remove_argv_flags(argv);

var res = script_execute(command, darray_length(argv), argv, flags);
return (res);
