argc = argument0;
argv = argument1;
flags = argument2;

if (argc <= 3) {
	scr_debug_print("Flags = " + string(flags));
	scr_debug_print("Argv  = " + string(argv));
	scr_debug_print("Argc  = " + string(argc));
	return (0);
}

var ini_name = "dr.ini";

var _offset = (argc == 5);
var ini_field = argv[1 + _offset];
var ini_key = argv[2 + _offset];
var new_value = argv[3 + _offset];

if (_offset) {
	ini_name = argv[1];
}

if (!ossafe_file_exists(ini_name)) {
	scr_derror_print("Error, ini file '" + ini_name + "' doesn't exists.");
	return (undefined);
}

var _check_type = _dcmd_ini_get_checking_type(flags, new_value);
ossafe_ini_open(ini_name);

if (_check_type == "string")
	ini_write_string(ini_field, ini_key, new_value);

else if (_check_type == "real")
	ini_write_real(ini_field, ini_key, real(new_value));

ossafe_ini_close();
ossafe_savedata_save();
