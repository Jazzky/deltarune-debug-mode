function dmenu_state_interact_var_changer()
{
    var _name = dvar_rows[dvertical_index];
    var _text = dkeyboard_texts[dhorizontal_index];
    var _count = 0;

    with (dvar_target)
    {
        if (dvar_write(id, _name, _text))
            _count++;
    }

    if (_count == 0)
        scr_debug_print(dstr("Could not change ", "Impossible de changer ") + _name);
    else
        scr_debug_print(_name + " = " + _text + " (x" + string(_count) + ")");
}
