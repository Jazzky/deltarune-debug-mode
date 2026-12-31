os = -1
siner = 0;
handmode = 0
obj_spd = 5;
destroy_timer = -1;
flashing = 1
inst_valid = 0;
obj_persist = 0;
pos_saved = false;
x_obj = 0;
y_obj = 0;
depth_obj = 0;

mcx = 320;
mcy = 240;

global.flag[7] = 1;

if (!variable_instance_exists(id, "selmode"))
{
    selmode = 0;
}

hm_name[0] = dstr("Absolute Transform", "Déplacement absolu");
hm_name[1] = dstr("Relative Pointer", "Curseur relatif");
move_interact[0] = dstr("Arrows", "Flèches");
move_interact[1] = dstr("Mouse", "Souris");
