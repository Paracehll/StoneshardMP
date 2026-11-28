if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074);

var _success = false;

with (interact_id)
{
    if (image_alpha == 1)
    {
        ds_map_set(data, "identified", true);
        identified = true;
        sh_diss = 200;
        
        if (inmouse)
        {
            scr_guiInteractiveEventPerform(id, 1);
            scr_guiInteractiveEventPerform(id, 0);
        }
        
        _success = true;
    }
}

if (_success)
{
    var _parent = scr_search_inventory_instance_by_data(parent);
    
    with (_parent)
    {
        scr_actionsLog("useItem", [scr_actionsLogGetName(5376), scr_actionsLogGetAction("other"), scr_actionsLogGetName(id)]);
        sh_diss = 200;
    }
    
    event_user(0);
}

interact_id = -4;
