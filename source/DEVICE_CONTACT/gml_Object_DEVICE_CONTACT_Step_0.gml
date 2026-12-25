if (global.debug == 1)
{
    if (dkeybind_pressed("skip_device_contact"))
    {
        global.flag[6] = 0;
        snd_free_all();
        room_goto(room_krisroom);
    }
}
