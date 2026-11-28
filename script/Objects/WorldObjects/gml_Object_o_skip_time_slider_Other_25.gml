event_inherited();

switch (guiInteractiveState)
{
    case 20:
        if (!select && !position_meeting(global.guiMouseX, global.guiMouseY, id) && position_meeting(global.guiMouseX, global.guiMouseY, guiParent) && can_press_gui())
        {
            select = true;
            scr_guiInteractiveEventPerform(id, 37);
            select = false;
        }
        
        break;
    
    case 37:
        if (select)
        {
            var _partWidth = guiParent.partWidth;
            var _mouseX = clamp(global.guiMouseX - guiParent.x, 0, guiParent.sleepScale * _partWidth);
            var _i;
            
            for (_i = 0; _i < 24; _i++)
            {
                var _borderLeft = (_i * _partWidth) - (_partWidth / 2);
                var _borderRight = (_i * _partWidth) + (_partWidth / 2);
                
                if (_mouseX >= _borderLeft && _mouseX <= _borderRight)
                {
                    guiParent.position = _i;
                    break;
                }
            }
            
            scr_guiPositionOffsetUpdate(id, (_i * _partWidth) - 4, guiPositionOffsetTop);
        }
        
        break;
}
