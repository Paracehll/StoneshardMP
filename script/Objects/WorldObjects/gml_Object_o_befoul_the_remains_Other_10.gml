if (instance_exists(owner))
{
    var _tier = scr_globaldungeonTierGet();
    var _corpse = -4;
    
    repeat (100)
    {
        var _enemy = scr_FindMobByTag("Any", "Undead", clamp(_tier, 2, 5), "spectre", "Any", true);
        
        if (_enemy && string_count("skeleton", object_get_name(_enemy)) > 0)
        {
            _enemy = scr_enemy_create(point_x + 13, point_y + 13, _enemy, false);
            
            if (_enemy)
            {
                with (_enemy)
                {
                    instance_destroy_enemy_not_execute(true);
                    
                    with (corpse)
                    {
                        _corpse = id;
                        diss = 900;
                    }
                }
                
                break;
            }
        }
    }
    
    target_array = [];
    
    with (o_unit)
    {
        if (instance_exists(_corpse))
        {
            if (id != other.owner && scr_tile_distance(id, _corpse) == 1)
                array_push(other.target_array, id);
        }
    }
    
    var _target_array_size = array_length(target_array);
    
    for (var i = 0; i < _target_array_size; i++)
    {
        scr_skill_damage(target_array[i]);
        
        with (target_array[i])
            scr_animationCreate(x, y - 6, 14319, depth - 1);
    }
}

instance_destroy();
