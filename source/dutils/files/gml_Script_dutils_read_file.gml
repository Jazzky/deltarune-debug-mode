var basepath = argument0;

var path = dutils_get_filepath(basepath);
if (path == undefined)
	return (undefined);

var file = file_text_open_read(path);
var file_content = "";
while (!file_text_eof(file))
{
	file_content += file_text_readln(file);
}

file_text_close(file);
return (file_content);
