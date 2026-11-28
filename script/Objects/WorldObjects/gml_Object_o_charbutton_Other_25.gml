event_inherited();

switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 9537, [1, 2, 0, 4]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
