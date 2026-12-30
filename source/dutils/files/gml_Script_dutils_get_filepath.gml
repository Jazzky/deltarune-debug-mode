var basepath = argument0;
if (basepath == undefined)
	return (undefined);

var path_tries = darray(
	"./",
	working_directory + "/",
	working_directory + "/../"
);

var path;
var nb_tries = darray_length(path_tries);
for (var i = 0; i < nb_tries; i++) {
	path = path_tries[i] + basepath;

	if (file_exists(path))
		break;
}

if (i == nb_tries)
	return (undefined);

return (path);
