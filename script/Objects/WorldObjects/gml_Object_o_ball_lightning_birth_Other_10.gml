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
                
                if (!is_player(owner))
                {
                    var mass = scr_free_tile_in_line();
                    
                    if (array_length(mass) > 0)
                    {
                        xx = mass[0];
                        yy = mass[1];
                    }
                }
                
                var _dur = 5;
                var _count = 0;
                
                with (o_unit)
                {
                    if (scr_tile_distance(id, other.owner) <= 6 && (scr_instance_exists_in_list(4934) || scr_instance_exists_in_list(9587)))
                        _count++;
                }
                
                with (instance_create_depth(xx, yy, 0, spell))
                {
                    damage = other.damage;
                    direction = point_direction(x, y, other.point.x, other.point.y);
                    name = other.name;
                    owner = other.owner;
                    target = other.point;
                    is_crit = other.is_crit;
                    duration = scr_skill_get_duration(_dur + (2 * _count), owner);
                }
                
                with (owner)
                    scr_setside(other.point);
                
                if (is_player(owner))
                {
                    scr_allturn();
                    
                    with (o_player)
                        alarm[1] += 7;
                }
                
                is_execute = true;
            }
        }
    }
}
