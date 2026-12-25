var lst = argument0;
var access_lst = argument1;
var cur_depth = argument2;
var end_value = argument3;

var access_len = darray_length(access_lst);

if (cur_depth >= access_lst)
	return (end_value);

var key = access_lst[cur_depth];
if (cur_depth == (access_len - 1)) {
	lst[key] = end_value;
}
else {
	var next_layer = lst[key];
	lst[key] = _darray_backset(next_layer, access_lst, cur_depth + 1, end_value);
}

return (lst);
