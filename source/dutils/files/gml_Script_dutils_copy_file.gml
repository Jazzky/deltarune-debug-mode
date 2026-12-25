var src = argument0;
var dest = argument1;

var cur_path = "./";
var dest_parts = dutils_string_split(dest, "/");
var nb_dest_parts = darray_length(dest_parts);
for (var i = 0; i < nb_dest_parts; i++) {
	var new_path = dest_parts[i];

	cur_path += new_path;
	if (i  == (nb_dest_parts - 1))
		break;

	cur_path += "/";
	if (directory_exists(cur_path))
		continue;

	directory_create(cur_path);
}

dutils_write_file(cur_path, dutils_read_file(src));
