with (target)
{
    var _coordinate = scr_get_back_tiles(id, target, irandom_range(4, 6), false, true);
    var _x, _y;
    
    if (is_array(pathTargetTile) && array_length(pathTargetTile) > 0)
    {
        _x = pathTargetTile[0];
        _y = pathTargetTile[1];
    }
    else
    {
        _x = x;
        _y = y;
    }
    
    if (is_array(_coordinate))
    {
        _x = _coordinate[0];
        _y = _coordinate[1];
    }
    
    ds_list_add(lock_attack, 1);
    is_mage = true;
    is_damage_taken = false;
    scr_change_coordinat(_x, _y, id, true);
}

alarm[6] = 3;
