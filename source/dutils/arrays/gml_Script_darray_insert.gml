var lst = argument0;
var new_index = argument1;
var new_value = argument2;

var _size = darray_length(lst);

for (var i = _size; i > new_index; i--) {
	lst[i] = lst[i - 1];
}

lst[new_index] = new_value;
lst[_size + 1] = undefined;

return (lst);
