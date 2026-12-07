event_inherited();

switch (guiInteractiveState)
{
    case 0:
        if (enter)
        {
            simpleHoverText = name;
            simpleHoverColor = make_colour_rgb(149, 121, 106);
            hoverID = scr_hoverCreate(id, id, 9537, [2, 1, hoverOffsetX, hoverOffsetY]);
        }
        
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 4:
        break;
}
