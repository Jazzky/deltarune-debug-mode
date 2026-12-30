var argv = argument0;
var argc = darray_length(argv);

var flags = darray();
var flag_index = 0;

var flag_suffix = "--";
var flag_suf_len = string_length(flag_suffix);

for (var i = 1; i < argc; i++)
{
	var arg = argv[i];
	
	if (arg == flag_suffix)
		break;
	
	var arg_len = string_length(arg);
	if (arg_len >= 2 && (string_copy(arg, 1, flag_suf_len) == flag_suffix))
		flags[flag_index++] = string_copy(arg, 1 + flag_suf_len, arg_len - flag_suf_len);
}

flags[flag_index] = undefined;
return (flags);
