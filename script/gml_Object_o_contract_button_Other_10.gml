switch (guiInteractiveState)
{
    case 0:
        enter = true;
        break;
    
    case 1:
        enter = false;
        break;
    
    case 2:
        if (enter)
            event_perform(ev_mouse, ev_left_press);
        
        break;
}
