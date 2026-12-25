var argc = argument_count;

var lst = argument0;
var new_val = argument[argc - 1];

if (argc < 3)
	return (lst);

var access_lst = darray();
var access_len = 0;
for (var i = 1; i < (argc - 1); i++) {
	access_lst[access_len++] = argument[i];
}
access_lst[access_len] = undefined;

lst = _darray_backset(lst, access_lst, 0, new_val);

return (lst);
