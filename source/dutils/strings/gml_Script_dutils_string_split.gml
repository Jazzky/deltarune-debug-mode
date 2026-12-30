var str = argument0;
var delimiter = argument1;
var remove_empty = argument2;

if (argument_count < 3)
	remove_empty = false;

var res = darray();
var res_len = 0;

var delim_len = string_length(delimiter);
var str_len = string_length(str);

var cur_part = "";
for (var i = 1; i <= str_len; i++) {
	var mychar = string_char_at(str, i);

	if (string_copy(str, i, delim_len) == delimiter) {
		res[res_len++] = cur_part;
		i += (delim_len - 1);
	}
	else {
		cur_part += string_char_at(str, i);
	}
}

if (cur_part != "")
	res[res_len++] = cur_part;

res[res_len] = undefined;
return (res);
