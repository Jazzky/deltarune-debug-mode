function dmenu_kb_inst_manager_spr_index()
{
	if (keyboard_check_pressed(vk_escape) || up_pressed || down_pressed)
		return (1);

	var _exit = enter_pressed;
	if (!_exit)
		return (-1);

	var spr_index_substr = dkeyboard_texts[0];
	var _inst = obj_dmenu_system.sel_inst;

	if (i_ex(_inst))
	{
		var _checksprite = asset_get_index(spr_index_substr);

		if (_checksprite != -1 && asset_get_type(spr_index_substr) == asset_sprite)
		{
			_inst.sprite_index = _checksprite;
			scr_debug_print(dstr("Sprite index changed to ", "Sprite index changé en ") + spr_index_substr);
			return (0);
		}
		else
		{
			scr_debug_print(dstr("This sprite doesn't exist", "Ce sprite n'existe pas"));
			return (1);
		}
	}

	scr_debug_print(dstr("This instance doesn't exist", "Cette instance n'existe pas"));
	return (1);
}
