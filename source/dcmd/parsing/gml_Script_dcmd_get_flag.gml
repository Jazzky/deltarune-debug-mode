var flag_list = argument0;

var target = argument1;
var target_len = string_length(target);

var value_sep = "=";
var value_sep_len = string_length(value_sep);

var nb_flags = darray_length(flag_list);
for (var i = 0; i < nb_flags; i++)
{
	var cur_flag = flag_list[i];
	if (string_copy(cur_flag, 1, target_len) != target)
		continue;

	if (string_length(cur_flag) == target_len)
		return ("");

	if (string_copy(cur_flag, 1 + target_len, value_sep_len) == value_sep)
		return (string_copy(cur_flag, 1 + target_len + value_sep_len, string_length(cur_flag) - target_len - value_sep_len));
}
return ("");
