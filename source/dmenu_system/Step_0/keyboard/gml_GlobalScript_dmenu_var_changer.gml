function dmenu_kb_var_changer()
{
    if (keyboard_check_pressed(vk_escape))
    {
        if (dvertical_index == 0)
            dvar_filter = "";
        return (1);
    }

    if (dvertical_index == 0)
        return ((up_pressed || down_pressed || enter_pressed) ? 2 : -1);

    if (up_pressed || down_pressed)
        return (1);

    if (!enter_pressed)
        return (-1);

    dmenu_state_interact();
    return (0);
}
