var delimiter = argument0;
var lst = argument1;

var _size = darray_length(lst);
var res = "";

for (var i = 0; i < _size; i++) {
	if (i != 0)
		res += delimiter;

	res += lst[i];
}

return (res);
