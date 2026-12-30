var flags = argument0;
var try_value = defarg(argument1, undefined, 1, argument_count);

var check_int_flags = darray(
	"num", "int", "real"
);
var cur_check_len = darray_length(check_int_flags);

for (var i = 0; i < cur_check_len; i++) {
	if (!dcmd_flag_used(flags, check_int_flags[i]))
		continue;

	return ("real");
}

var check_str_flags = darray(
	"string", "str"
);
cur_check_len = darray_length(check_str_flags);

for (var i = 0; i < cur_check_len; i++) {
	if (!dcmd_flag_used(flags, check_int_flags[i]))
		continue;

	return ("string");
}


var default_ret = "string";
if (try_value == undefined)
	return (default_ret);

if (dutils_isnum(try_value, false))
	return ("real");

return (default_ret);
