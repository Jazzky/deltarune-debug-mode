function dmenu_state_update_var_changer()
{
    dmenu_title = dstr("Variable changer", "Changeur de variable");

    var _label = dstr("Search", "Recherche");
    var _reading = dutils_reading_kb();
    if (_reading && dvertical_index == 0)
    {
        _label = dstr("Search: ", "Recherche : ");
        dvar_filter = dkeyboard_texts[0];
    }

    dbuttons = [dmenu_makebt(_label + dvar_filter, string_length(_label))];
    dmenu_set_bttype(dbuttons[0], "keyboard");
    dvar_rows = [""];

    var _inst = dvar_first_instance(dvar_target);
    if (_inst == noone)
        exit;

    var _names = variable_instance_get_names(_inst);
    array_sort(_names, true);
    var _builtins = dvar_builtins();
    for (var i = 0; i < array_length(_builtins); i++)
        array_push(_names, _builtins[i]);

    // can type a path like arr[1][2]
    var _is_path = string_pos("[", dvar_filter) > 0;
    if (_is_path)
        _names = (string_char_at(dvar_filter, string_length(dvar_filter)) == "]") ? [dvar_filter] : [];

    set_derror_print(false);
    for (var i = 0; i < array_length(_names); i++)
    {
        var _name = _names[i];
        if (!_is_path && dvar_filter != "" && !string_pos(dvar_filter, _name))
            continue;

        var _row = array_length(dbuttons);
        var _xrange = [0, 0];

        if (!_is_path)
        {
            var _raw = variable_instance_get(_inst, _name);
            if (is_array(_raw) && array_length(_raw) > 0)
            {
                _xrange = [0, array_length(_raw) - 1];
                var _idx = (_row == dvertical_index) ? clamp(dhorizontal_index, 0, _xrange[1]) : 0;
                _name += "[" + string(_idx) + "]";
            }
        }

        var _res = dvar_read(_inst, _name);
        if (!_res.ok && _is_path)
            continue;

        var _shown = is_array(_res.value) ? "(array)" : string(_res.value);
        if (string_length(_shown) > 12)
            _shown = string_copy(_shown, 1, 10) + "..";
        if (_reading && _row == dvertical_index)
            _shown = dkeyboard_texts[dhorizontal_index];

        var _prefix = _name + " = |";
        var _bt = dmenu_makebt(_prefix + _shown + "|", string_length(_prefix), _xrange);
        dmenu_set_bttype(_bt, "keyboard");
        array_push(dbuttons, _bt);
        array_push(dvar_rows, _name);
    }
    set_derror_print(true);

    dbutton_layout = 1;
    dmenu_box = 1;
}
