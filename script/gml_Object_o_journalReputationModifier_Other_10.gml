switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, hoverObject, [1, 2, 0, 8, 1, 0, 0, -8, 0, 1, -8, 0, 2, 1, 8, 0]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
