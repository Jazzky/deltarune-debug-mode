var str = argument0;
var start = argument1;
var offset = argument2;

if (offset == undefined)
	offset = 0;

var str_len = string_length(str);
var start_len = string_length(start);

if (start_len > (str_len - offset))
	return (false);

for (var i = 1; i <= start_len; i++) {
	var str_char = string_char_at(str, i + offset);
	var start_char = string_char_at(start, i);

	if (str_char != start_char)
		return (false);
}

return (true);
