var cmd_str = argument0;
var cmd_len = string_length(cmd_str) + 1;

var argv = darray();
var argv_index = 0;

var cur_arg = "";
var arg_start_index = 1;

var cur_quote = "";

for (var i = arg_start_index; i < cmd_len; i++)
{
	var char = string_char_at(cmd_str, i);
	
	if (char == " " && cur_quote == "")
	{
		argv[argv_index++] = cur_arg;
		while (char == " " && ++i < cmd_len)
			char = string_char_at(cmd_str, i);

		i--;
		arg_start_index = i;
		cur_arg = "";
	}
	else if (char == "\"")
	{
		if (i != 1 && string_char_at(cmd_str, i - 1) == "\\")
			cur_arg += "\"";
		else if (cur_quote == char)
			cur_quote = "";
		else
			cur_quote = char;
	}
	else if (char != "\\")
	{
		cur_arg += char;
	}
}

if (cur_quote != "")
{
	scr_debug_print("Error: quotes not closed during command parsing (got " + cur_quote + ")");
	return (undefined);
}

if (string_char_at(cmd_str, string_length(cmd_str)) != " ")
	argv[argv_index++] = cur_arg;

argv[argv_index] = undefined;
return (argv);
