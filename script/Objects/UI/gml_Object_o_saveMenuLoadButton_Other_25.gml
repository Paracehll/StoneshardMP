event_inherited();

switch (guiInteractiveState)
{
    case 0:
        if (is_deactivate)
            hoverID = scr_hoverCreate(id, id, 9537, [0, 1, -5, 0, 2, 1, 5, 0]);
        
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
