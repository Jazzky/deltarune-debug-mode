if (scr_debug() && !dutils_reading_kb())
{
    if (dkeybind_pressed("maxtp"))
    {
        if (global.tension < 250)
        {
            global.tension = 250;
            scr_debug_print(dstr("TP to 250%", "PT à 250 %"));
        }
        else
        {
            global.tension = 0;
            scr_debug_print(dstr("TP to 0%", "PT à 0 %"));
        }
    }
    
    if (dkeybind_pressed("skip_turn"))
        scr_turn_skip();
        
	if (dkeybind_pressed("end_fight"))
    {
        scr_wincombat();
        scr_debug_print(dstr("Fight skipped", "Combat passé"));
    }

	if (dkeybind_pressed("end_fight_spare"))
	{
        scr_wincombat("spare");
        scr_debug_print(dstr("Fight skipped", "Combat passé"));
	}
}
