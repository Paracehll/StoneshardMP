if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074);

var _success = false;

with (interact_id)
{
    if (image_alpha == 1)
    {
        _success = true;
        
        if (object_is_ancestor(object_index, o_inv_bottle_water))
        {
            charge = max_charge;
            sh_diss = 200;
            image_alpha = 0.25;
            
            if (inmouse)
            {
                scr_guiInteractiveEventPerform(id, 1);
                scr_guiInteractiveEventPerform(id, 0);
            }
        }
        else if (object_is_ancestor(object_index, o_inv_dishes))
        {
            with (scr_inventory_change_item(dishes_object))
            {
                can_pick = false;
                image_alpha = 0.25;
            }
        }
    }
}

if (_success)
{
    scr_actionsLog("refillWell", [scr_actionsLogGetName(5376), scr_actionsLogGetWord(parent.actionsLogName)]);
    scr_allturn();
    audio_play_sound(snd_water_burden_unpick, 4, 0);
}

interact_id = -4;
