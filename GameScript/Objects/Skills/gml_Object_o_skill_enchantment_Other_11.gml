if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074);

var _success = false;

with (interact_id)
{
    if (image_alpha == 1)
    {
        scr_rerrol_item_simple(UnknownEnum.Value_2);
        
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
    with (parent)
    {
        scr_actionsLog("useItem", [scr_actionsLogGetName(5376), log_text, scr_actionsLogGetName(id)]);
        sh_diss = 200;
    }
    
    event_user(0);
}

interact_id = -4;

enum UnknownEnum
{
    Value_2 = 2
}
