var str = argument0;
var print_error = defarg(argument1, false, 1, argument_count);

var str_len = string_length(str);
if (str_len == 0)
	return (false);

for (var i = 1; i <= str_len; i++) {
	var mychar = string_char_at(str, i);

	if (dutils_ischar(mychar) || mychar == "_")
		continue;
	if (i > 1 && dutils_isdigit(mychar))
		continue;

	if (print_error)
		scr_derror_print("Error: '" + str + "' isn't a variable because of '" + mychar + "'");
	return (false);
}
return (true);
