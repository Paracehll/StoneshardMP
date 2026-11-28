duration -= 1;

if (duration < 1)
{
    with (owner)
    {
        target = other.target;
        
        if (x < 0)
        {
            var _coord = scr_tile_around_target(target, 1);
            
            if (array_length(_coord))
            {
                var _x = target.x + _coord[0];
                var _y = target.y + _coord[1];
                scr_change_coordinat(_x, _y, id, true);
                ai_is_on = true;
                visible = true;
                
                if (other.can_attack && scr_tile_distance(id, target) == 1)
                {
                    if (scr_enemy_hit())
                    {
                        scr_temp_incr_atr("max_hp", 0.2 * max_hp, -4, id, id);
                        scr_temp_incr_atr("CRT", 3, -4, id, id);
                    }
                }
                
                instance_destroy(other.id);
            }
        }
        else
        {
            instance_destroy(other.id);
        }
    }
}
