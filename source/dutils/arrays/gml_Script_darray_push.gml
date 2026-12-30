var lst = argument0;
var value = argument1;

var _size = darray_length(lst);

lst[_size] = value;
lst[_size + 1] = undefined;

return (lst);
