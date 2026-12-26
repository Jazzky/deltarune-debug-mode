var str = argument0;
var _end = argument1;

var str_len = string_length(str);
var end_len = string_length(_end);

if (end_len > str_len)
	return (false);

var offset = str_len - end_len;
for (var i = 1; i <= end_len; i++) {
	var str_char = string_char_at(str, i + offset);
	var end_char = string_char_at(_end, i);

	if (str_char != end_char)
		return (false);
}

return (true);
