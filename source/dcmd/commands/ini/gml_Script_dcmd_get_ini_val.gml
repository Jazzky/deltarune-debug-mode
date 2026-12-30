argc = argument0;
argv = argument1;
flags = argument2;

if (argc <= 2)
	return (0);

var ini_name = "dr.ini";

var ini_field = undefined;
var ini_key = undefined;
if (argc == 3) {
	ini_field = argv[1];
	ini_key = argv[2];
}
else if (argc == 4) {
	ini_name = argv[1];
	ini_field = argv[2];
	ini_key = argv[3];
}

if (!ossafe_file_exists(ini_name)) {
	scr_derror_print("Error, ini file '" + ini_name + "' doesn't exists.");
	return (undefined);
}

var _check_type = _dcmd_ini_get_checking_type(flags);
ossafe_ini_open(ini_name);

var res;
if (_check_type == "string")
	res = ini_read_string(ini_field, ini_key, undefined);

else if (_check_type == "real")
	res = ini_read_real(ini_field, ini_key, undefined);

ossafe_ini_close();

return (res);
