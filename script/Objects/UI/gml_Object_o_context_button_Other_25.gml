switch (guiInteractiveState)
{
    case 0:
        enter = true;
        
        if (is_string(simpleHoverText) && simpleHoverText != "")
            hoverID = scr_hoverCreate(id, id, 9537, [0, 1, -15, 0, 2, 1, 15, 0]);
        
        break;
    
    case 1:
        enter = false;
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 2:
        event_perform(ev_mouse, ev_left_press);
        break;
}
