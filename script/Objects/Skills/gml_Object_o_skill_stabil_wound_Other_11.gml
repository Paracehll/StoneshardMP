if (interact_id == -4)
    interact_id = instance_position(global.guiMouseX, global.guiMouseY, o_character_skeleton_progressbar);

var _success = false;

with (interact_id)
{
    if (!disabled)
    {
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
    scr_injury_stabil();
    event_user(0);
}

interact_id = -4;
