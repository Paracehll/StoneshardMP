if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point) && instance_exists(owner))
        {
            var xx = owner.x;
            var yy = owner.y;
            
            if (!is_player(owner))
            {
                var mass = scr_tile_around_target(owner, 3);
                
                if (array_length(mass))
                {
                    xx += mass[0];
                    yy += mass[1];
                }
            }
            else
            {
                xx = o_floor_target.x;
                yy = o_floor_target.y;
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
