var dest = argument0;
var dest_index = argument1;
var src = argument2;
var src_index = argument3;
var copy_len = argument4;

var dest_len = darray_length(dest);
var src_len = darray_length(src);

var offset = 0;
for (var i = src_index; i < copy_len; i++) {
	if (i >= src_len)
		break;

	dest[dest_index + offset] = src[i];
	offset++;
}

dest[dest_index + offset] = undefined;
