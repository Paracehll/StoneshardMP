if (!is_execute)
{
    with (o_stone_spikes_vengeance)
        instance_destroy();
    
    is_execute = true;
    var _id = id;
    
    with (point)
    {
        var _tile_array = scr_tile_around_target(id, 5, choose(6, 7));
        array_push(_tile_array, 0, 0);
        var _size = array_length(_tile_array);
        
        for (var i = 0; i < _size; i += 2)
        {
            var _x = x + _tile_array[i];
            var _y = y + _tile_array[i + 1];
            
            with (instance_create_depth(_x, _y, 0, o_vengeance_of_the_dead))
            {
                target = scr_tile_get_instance(_x, _y, 0, 0);
                damage = _id.damage;
                name = _id.name;
                owner = _id.owner;
                is_crit = _id.is_crit;
            }
            
            instance_create_depth(_x, _y, 0, o_vengeance_of_the_dead_grounds);
        }
    }
    
    with (owner)
    {
        is_cast_spell = 1;
        scr_skill_set_animation(488, "vengenceStart", 1, 0, true);
        scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);
        scr_audio_play_at(104);
    }
}
