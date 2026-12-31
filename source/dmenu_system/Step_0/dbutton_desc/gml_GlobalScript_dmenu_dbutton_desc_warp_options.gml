function dmenu_dbutton_desc_warp_options()
{
	var new_room = drooms_options.target_room;
	
	if (new_room == -1)
		new_room = room;
	
	dbutton_desc = dstr("Selected room: ", "Salle sélectionnée : ");
	dbutton_desc += room_get_name(new_room);
}
