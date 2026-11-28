event_inherited();

switch (guiInteractiveState)
{
    case 20:
        if (!select && !position_meeting(global.guiMouseX, global.guiMouseY, id) && position_meeting(global.guiMouseX, global.guiMouseY, guiParent) && can_press_gui())
        {
            track = true;
            trackDirection = global.guiMouseX > x;
        }
        
        break;
    
    case 21:
        if (track)
        {
            if (position_meeting(global.guiMouseX, global.guiMouseY, id) || !position_meeting(global.guiMouseX, global.guiMouseY, guiParent) || !can_press_gui())
            {
                track = false;
            }
            else
            {
                var _sens = sens;
                sens = sens / 4;
                
                if (trackDirection)
                {
                    scr_guiInteractiveEventPerform(id, 36);
                    track = global.guiMouseX > x;
                }
                else
                {
                    scr_guiInteractiveEventPerform(id, 35);
                    track = global.guiMouseX < x;
                }
                
                sens = _sens;
            }
        }
        
        break;
    
    case 37:
        if (select)
        {
            position = clamp(global.guiMouseX - selectOffsetX - guiParent.x, 0, positionEnd);
            event_user(1);
        }
        
        break;
}
