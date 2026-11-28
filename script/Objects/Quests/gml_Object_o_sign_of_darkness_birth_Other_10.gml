if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            var xx = point.x;
            var yy = point.y;
            
            if (scr_tile_mark_get_instance(xx div 26, yy div 26))
            {
                var _tile = scr_free_tile_array(xx, yy, 1, 1, false);
                
                if (is_array(_tile))
                {
                    xx += _tile[0];
                    yy += _tile[1];
                }
            }
            
            is_execute = true;
            
            with (instance_create_depth(xx, yy, 0, spell))
            {
                damage = other.damage;
                direction = point_direction(x, y, other.point.x, other.point.y);
                name = other.name;
                owner = other.owner;
                target = other.point;
                is_crit = other.is_crit;
            }
            
            with (owner)
                scr_setside(other.point);
        }
    }
}
