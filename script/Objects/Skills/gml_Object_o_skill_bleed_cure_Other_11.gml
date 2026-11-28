if (interact_id == -4)
    interact_id = instance_position(global.guiMouseX, global.guiMouseY, o_character_skeleton_progressbar);

var _success = false;

with (interact_id)
{
    if (!disabled)
    {
        var _bleedObjectIndex = __asset_get_index("o_db_bleed_" + keyMap);
        instance_destroy(scr_instance_exists_in_list(_bleedObjectIndex, o_player.buffs));
        
        if (enter)
        {
            scr_guiInteractiveEventPerform(id, 1);
            scr_guiInteractiveEventPerform(id, 0);
        }
        
        _success = true;
    }
}

if (_success)
{
    with (o_player)
    {
        with (instance_create_depth(x, y - 26 - 13, 0, o_gui_animation))
            charges = 1;
    }
    
    event_user(0);
}

interact_id = -4;
