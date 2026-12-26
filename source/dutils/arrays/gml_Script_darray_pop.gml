var lst = argument0;

var _size = darray_length(lst);
if (_size == 0)
	return (undefined);

var res = lst[_size - 1];
lst[_size - 1] = undefined;

return (res);
