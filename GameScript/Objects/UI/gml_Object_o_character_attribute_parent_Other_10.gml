switch (guiInteractiveState)
{
    case 0:
        simpleHoverText = attributeDescription;
        hoverID = scr_hoverCreate(id, id, 9537, hoverPlacementsArray);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
