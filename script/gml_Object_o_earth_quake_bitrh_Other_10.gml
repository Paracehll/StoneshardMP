if (!is_cast)
{
    var _is_open = 0;
    is_cast = true;
    
    if (!instance_exists(point))
        point = owner;
    
    var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
    var dur = (8 + (2 * _is_open)) * _crit;
    
    for (var i = -2; i <= 2; i += 1)
    {
        for (var j = -2; j <= 2; j += 1)
        {
            var _x = (point.x + (26 * i)) - 13;
            var _y = point.y + (26 * j);
            
            if (!scr_pat_prototype(_x, _y, 0, 0) || scr_tile_get_instance(_x, _y, 0, 0) || (i == 0 && j == 0))
            {
                with (instance_create_depth(_x, _y, 0, o_earth_quake_tile))
                {
                    owner = other.owner;
                    duration = scr_skill_get_duration(dur, owner);
                    is_crit = _crit;
                    var _dist = point_distance(other.point.x - 13, other.point.y - 13, _x, _y) / 26;
                    alarm[1] = max(1, _dist);
                }
            }
        }
    }
    
    with (point)
    {
        scr_skill_call_passive(6543, other.owner);
        last_attacker = -4;
        event_user(3);
    }
    
    scr_allturn();
}
