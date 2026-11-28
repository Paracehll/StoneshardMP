if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            is_execute = true;
            
            for (var i = -1; i <= 1; i += 1)
            {
                for (var j = -1; j <= 1; j += 1)
                {
                    var _x = point.x + (26 * i);
                    var _y = point.y + (26 * j);
                    
                    if (!scr_pat_prototype(_x, _y, 0, 0) || scr_tile_get_instance(_x, _y, 0, 0))
                    {
                        with (instance_create_depth(_x, _y, 0, o_petrification))
                        {
                            damage = other.damage;
                            direction = point_direction(x, y, other.point.x, other.point.y);
                            name = other.name;
                            owner = other.owner;
                            target = other.point;
                            is_crit = other.is_crit;
                            boulder = other.point;
                        }
                    }
                }
            }
        }
    }
}
