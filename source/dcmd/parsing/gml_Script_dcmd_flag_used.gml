var flag_list = argument0;

var target = argument1;
var target_len = string_length(target);

var value_sep = "=";
var value_sep_len = string_length(value_sep);

for (var i = 0; i < darray_length(flag_list); i++)
{
	var cur_flag = flag_list[i];
	if (string_copy(cur_flag, 1, target_len) != target)
		continue;

	if (string_length(cur_flag) == target_len)
		return (1);

	if (string_copy(cur_flag, 1 + target_len, value_sep_len) == value_sep)
		return (1);
}
return (0);
