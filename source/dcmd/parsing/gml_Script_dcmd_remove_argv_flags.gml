var argv = argument0;
var argc = darray_length(argv);

var check_flags = 1;
var flag_suffix = "--";
var flag_suf_len = string_length(flag_suffix);

var new_argv = darray();
var new_argc = 0;

for (var i = 0; i < argc; i++)
{
	var arg = argv[i];
	
	if (arg == flag_suffix)
	{
		check_flags = 0;
		continue;
	}
	
	if (check_flags && string_copy(arg, 1, flag_suf_len) == flag_suffix)
		continue;

	new_argv[new_argc++] = arg;
}

new_argv[new_argc] = undefined;
return (new_argv);
