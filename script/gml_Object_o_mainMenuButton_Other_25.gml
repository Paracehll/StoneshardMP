event_inherited();

if (!drawHover)
    exit;

switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 9537, hoverPlacementsArray);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
