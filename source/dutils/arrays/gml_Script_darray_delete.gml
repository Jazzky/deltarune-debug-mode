var lst = argument0;
var index = argument1;
var del_len = argument2;

var _size = darray_length(lst);

del_len = min(del_len, _size - index);

for (var i = index + del_len; i < _size; i++) {
	lst[i - del_len] = lst[i];
}

lst[i - del_len + 1] = undefined;

return (lst);
