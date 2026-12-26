selmode = 0;
global.flag[7] = 0;
global.interact = 0;

if (inst_valid == 1)
{
    var _inst = sel_obj;

    with (obj_dmenu_system)
    {
        sel_inst = _inst;
        global.interact = 1;

        dmenu_update_history("add");

        dmenu_state = "inst_manager";
        dvertical_index = 0;
        dmenu_start_index = 0;
        dhorizontal_index = 0;
        dhorizontal_page = 0;
        dcollapsed_categories = [];

        dmenu_state_update("inst_manager");
        dmenu_active = true;
    }
}
