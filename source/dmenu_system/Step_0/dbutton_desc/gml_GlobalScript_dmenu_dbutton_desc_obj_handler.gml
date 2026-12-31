function dmenu_dbutton_desc_obj_handler()
{
    var _desc_str = dstr("Object: ", "Objet : ") + object_get_name(sel_obj);
    dbutton_desc = _desc_str;
}
