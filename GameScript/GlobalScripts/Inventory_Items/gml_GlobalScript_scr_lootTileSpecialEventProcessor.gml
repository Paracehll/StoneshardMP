function scr_lootTileSpecialEventProcessor()
{
    if (scr_is_ground(x, y))
    {
        var _tile_object = scr_tile_mark_get_instance(x div 26, y div 26);
        
        if (_tile_object && instance_exists(_tile_object))
        {
            if (_tile_object.is_fire_tile)
                scr_lootTileFireEvent();
        }
        
        if (object_index == o_loot_caltrop)
        {
            var _x = x;
            var _y = y;
            var _trap_on_tile = false;
            
            if (_tile_object)
            {
                if (object_is_ancestor(_tile_object.object_index, o_trap))
                    _trap_on_tile = true;
            }
            
            var _instance = scr_tile_get_instance(_x, _y);
            
            if (_trap_on_tile || (_instance && object_is_ancestor(_instance.object_index, o_unit)))
            {
                var _array = scr_free_tile_array(x, y, 1);
                
                if (is_array(_array))
                {
                    _x += _array[0];
                    _y += _array[1];
                }
                else
                {
                    instance_destroy();
                    scr_simple_particles_create(24, 4);
                    exit;
                }
            }
            
            with (instance_create_depth(_x, _y, 0, o_trap_caltrops))
            {
                faction_key = "Player";
                scr_characterStatsUpdateAdd("usedTraps", 1);
                visible = true;
                locate = true;
                scr_audio_play_at(1154);
            }
            
            instance_destroy();
        }
    }
}
