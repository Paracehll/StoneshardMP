if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            if (instance_exists(owner))
            {
                var xx = point.x;
                var yy = point.y;
                is_execute = true;
                
                repeat (3)
                {
                    if (!scr_tile_mark_get_instance(xx div 26, yy div 26))
                    {
                        with (instance_create_depth(xx, yy, 0, spell))
                        {
                            damage = other.damage;
                            direction = point_direction(x, y, other.point.x, other.point.y);
                            name = other.name;
                            owner = other.owner;
                            target = other.point;
                            is_crit = other.is_crit;
                        }
                    }
                    
                    var _array = scr_free_tile_array(point.x, point.y, 1, true);
                    
                    if (is_array(_array) && array_length(_array) > 0)
                    {
                        xx = point.x + _array[0];
                        yy = point.y + _array[1];
                    }
                    else
                    {
                        break;
                    }
                }
                
                with (owner)
                    scr_setside(other.point);
            }
        }
    }
}
