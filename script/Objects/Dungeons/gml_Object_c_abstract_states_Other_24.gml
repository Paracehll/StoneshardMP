switch (guiInteractiveState)
{
    case 0:
        var _placementsArray = -4;
        
        if (is_enemy_modificator)
            _placementsArray = [0, 1, -5, 0, 2, 1, 5, 0];
        else
            _placementsArray = [1, 2, 0, 5];
        
        hoverID = scr_hoverCreate(id, id, 4740, _placementsArray);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
}
