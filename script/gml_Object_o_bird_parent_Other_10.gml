if (last_attacker)
{
    if (instance_exists(last_attacker))
    {
        var _unitDirection = point_direction(x, y, last_attacker.x, last_attacker.y);
        direction = _unitDirection + 180;
    }
    
    last_attacker = -4;
    event_user(1);
}
else
{
    var _unitNearest = -4;
    
    with (o_unit)
    {
        if (visible && !isFakeMob)
        {
            if (!object_is_ancestor(object_index, o_bird_parent))
            {
                var _unitDistanceCells = scr_tile_distance(id, other.id);
                
                if (_unitDistanceCells <= other.minDistanceCellsUnit)
                {
                    _unitNearest = id;
                    break;
                }
            }
        }
    }
    
    if (_unitNearest)
    {
        var _unitDirection = point_direction(x, y, _unitNearest.x, _unitNearest.y);
        direction = _unitDirection + 180;
        event_user(1);
    }
}
