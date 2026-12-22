function dmenu_state_interact_obj_handler()
{
	if (dvertical_index == 0)
	{
		dmenu_state = "obj_create";
		exit;
	}

	var real_index = asset_get_index(dbuttons[dvertical_index].data);
	sel_obj = real_index;
	if (instance_number(sel_obj) <= 1)
	{
		sel_inst = sel_obj;
		dmenu_state = "inst_manager";
	}
	else
	{
		dmenu_state = "obj_manager";
	}
}

function dmenu_state_interact_obj_create()
{
	if (dvertical_index != 0)
	{
		global.flag[7] = 1;
		instance_create(0, 0, obj_dmode_xy);
		var obj_id = asset_get_index(string(dbuttons[dvertical_index].data));
		var obj_new = instance_create(obj_mainchara.x, obj_mainchara.y, obj_id);

		with (obj_dmode_xy)
			sel_obj = obj_new;

		dpop_history();
		dmenu_active = false;
	}
}

function dmenu_state_interact_obj_manager()
{
	if (dvertical_index == 0)
	{
		global.flag[7] = 1;
		instance_create(0, 0, obj_dmode_xy);
		var _obj = sel_obj;

		with (obj_dmode_xy)
		{
			selmode = 1;
			flashing = 0;
			sel_obj = _obj;
		}

		dpop_history();
		dmenu_active = false;
	}
	if (dvertical_index == 2)
	{
		global.flag[7] = 1;
		instance_create(0, 0, obj_dmode_xy);
		var obj_new = instance_create(obj_mainchara.x, obj_mainchara.y, sel_obj);

		with (obj_dmode_xy)
			sel_obj = obj_new;

		dpop_history();
		dmenu_active = false;
	}
	if (dvertical_index == 3)
	{
		with (sel_obj)
		{
			instance_destroy();
		}
		scr_debug_print(dstr("Deleted all instances of ", "Toutes les instances supprimées de : ") + object_get_name(sel_obj));
	}
}

function dmenu_state_interact_inst_manager()
{
	if (dvertical_index == 0 || dvertical_index == 2 || dvertical_index == 3)
	{
		scr_debug_print("Not available for now")
	}
	if (dvertical_index == 1)
	{
		global.flag[7] = 1;
		instance_create(0, 0, obj_dmode_xy);
		var _inst = sel_inst;

		with (obj_dmode_xy)
		sel_obj = _inst;

		dpop_history();
		dmenu_active = false;
	}
	if (dvertical_index == 4)
	{
		with (sel_inst)
		{
			instance_destroy();
		}
		scr_debug_print(dstr("Instance deleted of: ", "Instance supprimée de : ") + object_get_name(sel_obj));
	}
}
