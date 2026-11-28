switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, npcID, hoverObject, [1, 2, 0, 8, 1, 0, 0, -8, 2, 1, 8, 0, 0, 1, -8, 0]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
