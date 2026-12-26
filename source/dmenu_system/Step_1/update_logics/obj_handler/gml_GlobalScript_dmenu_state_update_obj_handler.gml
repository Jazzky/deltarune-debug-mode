function dmenu_state_update_obj_handler()
{
    dmenu_title = dstr("Game Object List", "Liste de Game Objects");
    dbuttons = [
        dmenu_makebt(dstr("Create object instance", "Créer instance d'objet"), -1),
        dmenu_makebt(dstr("Search", "Recherche"), -1)
    ];

    dmenu_set_bttype(dbuttons[1], "keyboard");

    var obj_substr = dkeyboard_texts[0];
    if (dutils_reading_kb() || obj_substr != "")
    {
        dbuttons[1].text = dstr("Contains: ", "Contient : ");
        dbuttons[1].data = string_length(dbuttons[1].text);
        dbuttons[1].text += obj_substr;
    }

    obj_list = [];
    with (all)
    {
        var _name = object_get_name(object_index);
        if (!darray_contains(other.obj_list, _name))
        {
            array_push(other.obj_list, _name);
        }
    }

    for (var i = 0; i < array_length(obj_list); i++)
    {
        if (!string_pos(obj_substr, obj_list[i]))
        {
            continue;
        }
        var combined = obj_list[i];
        array_push(dbuttons, dmenu_makebt(combined, combined));
    }
    dbutton_layout = 1;
    dmenu_box = 1;
}

function dmenu_state_update_obj_create()
{
    dmenu_title = dstr("Create Game Object", "Créer un Game Object");
    dbuttons = [
        dmenu_makebt(dstr("Search", "Recherche"), -1)
    ];

    dmenu_set_bttype(dbuttons[0], "keyboard");

    var obj_substr = dkeyboard_texts[0];
    if (dutils_reading_kb() || obj_substr != "")
    {
        dbuttons[0].text = dstr("Name: ", "Nom : ");
        dbuttons[0].data = string_length(dbuttons[0].text);
        dbuttons[0].text += obj_substr;
    }

    for (var i = 0; i < array_length(all_obj_list); i++)
    {
        if (!string_pos(obj_substr, all_obj_list[i]))
        {
            continue;
        }
        var combined = all_obj_list[i];
        array_push(dbuttons, dmenu_makebt(combined, combined));
    }
    dbutton_layout = 1;
    dmenu_box = 1;
}

function dmenu_state_update_obj_manager()
{
    dmenu_title = dstr("Manage object", "Gestion de l'objet");
    dbuttons = [
        dmenu_makebt(dstr("Select instance", "Sélectionner instance"), 0),
        dmenu_makebt(dstr("Change all var", "Changer var à tous"), 1),
        dmenu_makebt(dstr("Create new instance", "Créer nouvelle instance"), 2),
        dmenu_makebt(dstr("Delete all instances", "Supprimer toutes instances"), 3)
    ];

    dbutton_layout = 1;
    dmenu_box = 1;
}

function dmenu_state_update_inst_manager()
{
    dmenu_title = dstr("Manage instance", "Gestion de l'instance");
    dbuttons = [
        dmenu_makebt(dstr("Change var", "Changer var"), 0),
        dmenu_makebt(dstr("Move", "Bouger"), 1),
        dmenu_makebt(dstr("Change sprite index", "Changer l'index sprite"), 2),
        dmenu_makebt(dstr("Duplicate", "Dupliquer"), 3),
        dmenu_makebt(dstr("Delete", "Supprimer"), 4)
    ];

    dmenu_set_bttype(dbuttons[2], "keyboard");

    var spr_index_substr = dkeyboard_texts[0];
    if (dutils_reading_kb() || spr_index_substr != "")
    {
        dbuttons[2].text = dstr("Asset: ", "Asset : ");
        dbuttons[2].data = string_length(dbuttons[2].text);
        dbuttons[2].text += spr_index_substr;
    }

    dbutton_layout = 1;
    dmenu_box = 1;
}
