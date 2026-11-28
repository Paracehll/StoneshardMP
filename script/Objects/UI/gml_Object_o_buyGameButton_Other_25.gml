switch (guiInteractiveState)
{
    case 0:
        enter = true;
        scr_cursorUpdate(2141);
        break;
    
    case 1:
        enter = false;
        scr_cursorUpdate(2136);
        break;
    
    case 4:
        if (enter)
            steam_activate_overlay_store(625960);
        
        break;
}
