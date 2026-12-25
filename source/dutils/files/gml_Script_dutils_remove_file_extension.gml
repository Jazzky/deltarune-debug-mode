var filename = argument0;

var name_len = string_length(filename);
for (var i = name_len; i > 1; i--) {
	var mychar = string_char_at(filename, i);

	if (mychar == ".")
		break;
}

if (i == 1)
	return (filename);

return (string_copy(filename, 1, i - 1));
