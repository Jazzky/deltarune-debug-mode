function dmode_validate_obj(_obj)
{
    if (!instance_exists(_obj))
    {
        scr_debug_print(dstr("Object could not be created", "L'objet n'a pas pu être créé"));
        return false;
    }

    if (!sprite_exists(_obj.sprite_index))
    {
        scr_debug_print(dstr("Object has no valid sprite", "L'objet n'a pas de sprite valide"));
        with (_obj) instance_destroy();
        return false;
    }

    return true;
}
