switch (guiInteractiveState)
{
    case 0:
        if (!enter)
            enter = true;
        
        break;
    
    case 1:
        if (enter)
        {
            enter = false;
            markID = -4;
            event_user(1);
            highlightGridX = -1;
            highlightGridY = -1;
            event_user(2);
        }
        
        break;
    
    case 14:
        if (!edge)
        {
            dragNext = true;
            event_user(3);
        }
        
        break;
    
    case 34:
        if (drag)
        {
            dragNext = false;
            event_user(3);
        }
        
        break;
    
    case 17:
    case 18:
        if (!drag && !edge)
        {
            with (guiParent)
            {
                mapScaleNext += ((other.guiInteractiveState == 17) ? 0.1 : -0.1);
                mapScaleMouseX = global.guiMouseX - x;
                mapScaleMouseY = global.guiMouseY - y;
                mapScaleSpeed = 0.2;
                mapTargetGridX = -4;
                mapTargetGridY = -4;
            }
        }
        
        break;
    
    case 37:
        if (drag)
        {
            with (guiParent)
            {
                mapOffsetNextX -= global.guiMouseDeltaX;
                mapOffsetNextY -= global.guiMouseDeltaY;
            }
        }
        
        edgeNext = global.edgeCamera && guiParent.fullscreen && !drag && !instance_exists(o_globalmapMarksUserContext) && !instance_exists(o_globalmap_cart_confirm_panel) && (global.mouse_edge_x != 0 || global.mouse_edge_y != 0);
        event_user(4);
        break;
}
