switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 2526, [2, 1, 8, 0, 0, 1, -8, 0]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
