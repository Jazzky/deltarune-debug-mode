function _dmenuback_get_dbutton_desc_updater()
{
	var state = dmenu_state;

	switch (state)
	{
		case "warp_options":
			return (dmenu_dbutton_desc_warp_options);

		case "debug_save":
			return (dmenu_dbutton_desc_dsaves_main_menu);

		case "debug_save_options":
			return (dmenu_dbutton_desc_dsaves_options);

		case "obj_manager":
		case "inst_manager":
		case "var_changer":
			return (dmenu_dbutton_desc_obj_handler);
	}

	state = dmenu_parent_state;
	switch (state)
	{
		case "items":
			return (dmenu_dbutton_desc_items);
	}

	return (undefined);
}

function dmenuback_update_dbutton_desc()
{
	var callfunc = _dmenuback_get_dbutton_desc_updater();
	if (callfunc == undefined)
		exit;
	
	callfunc();
}
