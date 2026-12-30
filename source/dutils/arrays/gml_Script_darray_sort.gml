var lst = argument0;
var sorting_func = argument1;

if (argument_count == 0)
	sorting_func = true;

var lst_size = darray_length(lst);
var custom_func = (typeof(sorting_func) != "bool");

for (var i = 0; i < lst_size; i++) {
	for (var j = i + 1; j < lst_size; j++) {
		var value1 = lst[i];
		var value2 = lst[j];

		var order;
		if (custom_func) {
			order = script_execute(sorting_func, value1, value2);
		}
		else {
			order = ((value1 > value2) == custom_func) ? 1 : -1;
		}

		if (order == -1) {
			var temp = lst[i];

			lst[i] = lst[j];
			lst[j] = temp;
		}
	}
}

return (lst);
