event_inherited();

switch (guiInteractiveState)
{
    case 20:
        if (!select && !position_meeting(global.guiMouseX, global.guiMouseY, id) && position_meeting(global.guiMouseX, global.guiMouseY, guiParent) && can_press_gui())
        {
            select = true;
            selectOffsetX = sprite_width / 2;
            scr_guiInteractiveEventPerform(id, 37);
            selectOffsetX = 0;
            select = false;
        }
        
        break;
    
    case 37:
        if (select)
        {
            position = clamp(global.guiMouseX - selectOffsetX - guiParent.x, positionMin, positionMax);
            positionPercent = scr_convertToNewRange(position, 0, 1, positionMin, positionMax);
            event_user(1);
        }
        
        break;
}
