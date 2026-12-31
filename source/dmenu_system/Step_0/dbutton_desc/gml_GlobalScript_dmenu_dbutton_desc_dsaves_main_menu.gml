function dmenu_dbutton_desc_dsaves_main_menu()
{
	dbutton_desc = dstr(
		"[I] - Import individual\n[Alt+I] - Batch import",
		"[I] - Importation unique\n[Alt+I] - Importation par lot"
	);

	if (dvertical_index > 0)
	{
		if (is_struct(cur_btn.data))
			dbutton_desc = cur_btn.data.desc;
		else
			dbutton_desc = "";
	}
}
