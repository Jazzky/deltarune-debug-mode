var lst = argument0;
var cutoff = argument1;

if (cutoff < 0) {
	var _temp_len = darray_length(lst);
	cutoff = _temp_len + cutoff;
}

lst[cutoff] = undefined;

return (lst);
