var arg_passed_value = argument0;
var default_value = argument1;
var asked_arg = argument2;
var nb_arg = argument3;

if (argument_count == 0)
	return (undefined);

if (argument_count < 4)
	return (arg_passed_value);

if (asked_arg < nb_arg)
	return (arg_passed_value);

return (default_value);
