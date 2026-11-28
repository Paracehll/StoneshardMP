function scr_enemy_find_ally_state(arg0)
{
    var _target = -4;
    
    with (o_unit)
    {
        if (faction_key == other.faction_key && state == arg0)
        {
            if (state == "npc combat" && !instance_exists(target))
            {
            }
            else
            {
                var _dist = scr_tile_distance(id, other.id);
                
                if ((other.visible && _dist <= other.VSN) || _dist <= 3)
                {
                    if (id != other.id && scr_enemy_line_of_sight(other.id, grid_x, grid_y, other.los_flags))
                    {
                        _target = id;
                        break;
                    }
                }
            }
        }
    }
    
    return _target;
}

function scr_enemy_find_ally_attack_state()
{
    var _target = -4;
    
    with (o_unit)
    {
        if (faction_key == other.faction_key && state == "attack")
        {
            var _dist = scr_tile_distance(id, other.id);
            
            if ((other.visible && _dist <= other.VSN) || _dist <= 3)
            {
                if (id != other.id && scr_enemy_line_of_sight(other.id, grid_x, grid_y, other.los_flags))
                {
                    _target = id;
                    break;
                }
            }
        }
    }
    
    return _target;
}
