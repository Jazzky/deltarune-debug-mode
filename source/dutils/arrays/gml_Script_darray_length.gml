var lst = argument0;
var __limit = defarg(argument1, 99999, 1, argument_count);

for (var i = 0; i < __limit; i++) {
	if (lst[i] == undefined)
		return (i);
}

return (-10);
