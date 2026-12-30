var filepath = argument0;
var content = argument1;

var file = file_text_open_write(filepath);
file_text_write_string(file, content);
file_text_close(file);
