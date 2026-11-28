if (instance_exists(target) && instance_exists(owner))
{
    var _list = scr_bresenhams_line_get_list(owner.x, owner.y, target.x, target.y);
    var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
    var _enemy_count = 0;
    var _enemy_array = array_create(0);
    var _size = ds_list_size(_list);
    
    for (var i = 0; i < _size; i += 2)
    {
        var _x = ds_list_find_value(_list, i) * 26;
        var _y = ds_list_find_value(_list, i + 1) * 26;
        
        if (__is_undefined(_x) || __is_undefined(_y))
            continue;
        
        var _inst = scr_tile_get_instance(_x, _y, 0, 0);
        
        if (instance_exists(_inst))
        {
            if (_inst != owner && _inst != id)
            {
                if (scr_can_be_broken(_inst))
                {
                    var _inst_in_array = false;
                    
                    for (var j = 0; j < array_length(_enemy_array); j++)
                    {
                        if (_inst == _enemy_array[j])
                        {
                            _inst_in_array = true;
                            break;
                        }
                    }
                    
                    if (!_inst_in_array)
                    {
                        if (scr_chance_value(((14 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100) * (1 - (_inst.Fire_Resistance / 100))))
                            scr_effect_create(5912, irandom_range(2, 3) * _crit, _inst, owner);
                        
                        Fire_Damage = 6 * (1 + (owner.Pyromantic_Power / 100));
                        scr_skill_damage(_inst);
                        
                        if (object_is_ancestor(_inst.object_index, o_enemy))
                            _enemy_count++;
                        
                        array_push(_enemy_array, _inst);
                        
                        with (o_pass_skill_excess_heat)
                        {
                            target = _inst;
                            event_user(3);
                        }
                    }
                }
            }
        }
    }
    
    _list = __dsDebuggerListDestroy(_list);
    
    if (scr_water_filter(target.x, target.y, target.x, target.y))
    {
        scr_create_fire_on_tile(target.x, target.y, owner);
        instance_create_depth(target.x, target.y, 0, o_explosion_hole);
    }
    
    for (var i = -1; i <= 1; i += 1)
    {
        for (var j = -1; j <= 1; j += 1)
        {
            var _x = target.x + (26 * i);
            var _y = target.y + (26 * j);
            
            if (scr_water_filter(_x, _y, _x, _y))
            {
                if (!scr_pat_prototype(_x, _y, 0, 0) || scr_tile_get_instance(_x, _y, 0, 0))
                {
                    with (instance_create_depth(_x, _y, 0, o_melting_ray_impact))
                    {
                        owner = other.owner;
                        name = other.name;
                        damage = other.damage;
                        enemy_count = _enemy_count;
                    }
                }
            }
        }
    }
    
    scr_audio_play_at(choose(1989, 1990));
}
