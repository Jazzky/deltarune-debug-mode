function dmenu_init_obj_handler()
{
    sel_obj = noone;
    sel_inst = noone;
    dvar_target = noone;
    dvar_filter = "";
    dvar_rows = [];
    obj_list = [];
    all_obj_list = [];
    var index = 0;

    while (true)
    {
        var obj_name = object_get_name(index);

        if (obj_name == "<undefined>" || obj_name == "")
        {
            break;
        }

        array_push(all_obj_list, obj_name);
        index++;
    }
}
