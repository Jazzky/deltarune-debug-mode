var variable = argument0;
var type = argument1;
var print_error = defarg(argument2, false, 2, argument_count);

switch (type) {
	case "char":
		return (dutils_ischar(variable, print_error));

	case "ws":
	case "whitespace":
		return (dutils_iswhitespace(variable, print_error));

	case "digit":
		return (dutils_isdigit(variable, print_error));

	case "int":
		return (dutils_isint(variable, print_error));

	case "uint":
		return (dutils_isuint(variable, print_error));

	case "var":
		return (dutils_isvar(variable, print_error));

	case "num":
	case "real":
	case "number":
		return (dutils_isnum(variable, print_error));
}
return (false);
