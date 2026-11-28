switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 4839, [2, 1, 5, 0]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
