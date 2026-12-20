function dutils_get_debug_depth(arg0)
{
	var object_name = arg0;

	switch (object_name) {
		case "dprint":
			return (-99999);

		case "dconsole":
			return (-90000);

		case "dmenu":
			return (-80000);

		case "dprint_pers":
			return (-10000);
	}
	return (0);
}
