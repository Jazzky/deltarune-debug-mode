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
		var obj_id = asset_get_index(string(dbuttons[dvertical_index].data));
		var obj_new = instance_create(obj_mainchara.x, obj_mainchara.y, obj_id);
		if (!dmode_validate_obj(obj_new))
			exit;

		instance_create(0, 0, obj_dmode_xy);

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
		instance_create(0, 0, obj_dmode_xy);
		var _obj = sel_obj;

		with (obj_dmode_xy)
		{
			selmode = 1;
			flashing = 0;
			sel_obj = _obj;
		}

		dmenu_active = false;
	}
	if (dvertical_index == 1)
	{
		dmenu_open_var_changer(sel_obj);
	}
	if (dvertical_index == 2)
	{
		instance_create(0, 0, obj_dmode_xy);
		var obj_new = instance_create(obj_mainchara.x, obj_mainchara.y, sel_obj);

		with (obj_dmode_xy)
			sel_obj = obj_new;

		dmenu_active = false;
	}
	if (dvertical_index == 3)
	{
		with (sel_obj)
		{
			instance_destroy();
		}

		dmenu_active = false;
		global.interact = 0;
		scr_debug_print(dstr("Deleted all instances of ", "Toutes les instances supprimées de : ") + object_get_name(sel_obj));
	}
}

function dmenu_state_interact_inst_manager()
{
	var _inst = sel_inst;

	if (dvertical_index == 0)
	{
		dmenu_open_var_changer(_inst);
	}
	if (dvertical_index == 1)
	{
		instance_create(0, 0, obj_dmode_xy);

		with (obj_dmode_xy)
		{
			sel_obj = _inst;
			obj_persist = 1;
		}

		dpop_history();
		dmenu_active = false;
	}
	if (dvertical_index == 3)
    {
        var _target = sel_inst;

        if (instance_exists(_target))
        {
            var _copy = instance_create(_target.x + 20, _target.y + 20, _target.object_index);

            with (_copy)
            {
                sprite_index = _target.sprite_index;
                image_index = _target.image_index;
                image_speed = _target.image_speed;
                image_xscale = _target.image_xscale;
                image_yscale = _target.image_yscale;
                image_angle = _target.image_angle;
                image_blend = _target.image_blend;
                depth = _target.depth;
                is_debug_copy = true;
            }

            sel_inst = _copy;
            scr_debug_print(dstr("Instance duplicated: ", "Instance dupliquée : ") + object_get_name(_copy.object_index));
        }
        else
        {
            scr_debug_print(dstr("Instance no longer exists!", "L'instance n'existe plus !"));
        }

		instance_create(0, 0, obj_dmode_xy);

		with (obj_dmode_xy)
		{
			sel_obj = _copy;
		}

		dpop_history();
		dmenu_active = false;
    }
	if (dvertical_index == 4)
	{
		with (sel_inst)
		{
			instance_destroy();
		}

		dmenu_active = false;
		global.interact = 0;
		scr_debug_print(dstr("Instance deleted of: ", "Instance supprimée de : ") + object_get_name(sel_obj));
	}
}

function dmenu_open_var_changer(_target)
{
    dvar_target = _target;
    dvar_filter = "";
    dvar_rows = [];
    dmenu_state = "var_changer";
}
