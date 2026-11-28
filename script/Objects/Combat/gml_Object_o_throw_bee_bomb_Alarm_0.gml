if (instance_exists(owner))
{
    Hit_Chance = 40 + owner.PRC;
    
    with (target)
    {
        var _coordinate = scr_get_back_tiles(id, other.owner, 1);
        var _x = _coordinate[0];
        var _y = _coordinate[1];
        
        if (_x != x && _y != y)
        {
            other.target = instance_create_depth(_x, _y, 0, o_attacked_target);
        }
        else
        {
            for (var i = 1; i <= 3; i++)
            {
                _coordinate = scr_tile_around_target(id, i);
                
                if (array_length(_coordinate) > 0)
                {
                    _x = x + _coordinate[0];
                    _y = y + _coordinate[1];
                    other.target = instance_create_depth(_x, _y, 0, o_attacked_target);
                    break;
                }
            }
        }
    }
}

event_inherited();
