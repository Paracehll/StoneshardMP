switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 871, [2, 1, 6, 0]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
