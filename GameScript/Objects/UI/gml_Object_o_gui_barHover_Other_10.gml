switch (guiInteractiveState)
{
    case 0:
        if (instance_exists(o_player))
            hoverID = scr_hoverCreate(id, o_player.id, hoverObject, [1, 0, 0, -17]);
        
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
