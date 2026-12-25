var argc = argument_count;
var str = argument0;
var print_error = defarg(argument1, false, 1, argc);
var is_uint = defarg(argument2, false, 2, argc);

var str_len = string_length(str);
if (str_len == 0)
	return (false);

for (var i = 1; i <= str_len; i++) {
	var mychar = string_char_at(str, i);

	if (i == 1 && mychar == "-" && !is_uint)
		continue;

	if (dutils_isdigit(mychar))
		continue;

	if (print_error)
		scr_derror_print("Error: '" + str + "' isn't a integer because if '" + mychar + "'");
	return (false);
}
return (true);
