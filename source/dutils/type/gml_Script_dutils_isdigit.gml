var char = argument0;
var print_error = defarg(argument1, false, 1, argument_count);

if (string_length(char) != 1) {
	if (print_error)
		scr_derror_print("Error: '" + char + "' isn't a digit because len isn't 1");
	return (false);
}

var res = (char >= "0" && char <= "9");
if (!res && print_error)
	scr_derror_print("Error: '" + char + "' is an invalid digit");
return (res);
