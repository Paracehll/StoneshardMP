function scr_npc_trigger_player_assault(arg0 = 10, arg1 = true, arg2 = -4, arg3 = 999)
{
    var _any = false;
    var _disorder_called = false;
    var _objects = [];
    var _safe_location = false;
    
    if (scr_isSafeLocation())
    {
        array_push(_objects, 4563);
        _safe_location = true;
    }
    
    if (instance_exists(o_brewery_npc))
        array_push(_objects, 1647);
    
    if (instance_exists(o_npc_leif_merc01) || instance_exists(o_npc_leif_merc02))
        array_push(_objects, 1473, 769);
    
    if (instance_exists(o_npc_vineyard_thief))
        array_push(_objects, 1649);
    
    var _count = array_length(_objects);
    
    if (_count == 0)
        return false;
    
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _object_index = _objects[i];
        
        with (_object_index)
        {
            if (!is_neutral || is_simple)
                continue;
            
            var _player_distance = scr_tile_distance(id, 5376);
            
            if (arg0 >= 0 && _player_distance > arg0)
                continue;
            
            if (instance_exists(arg2))
            {
                var _source_distance = scr_tile_distance(id, arg2);
                
                if (_source_distance > arg3)
                    continue;
            }
            
            if (arg1 || scr_enemy_vision_check(5376))
            {
                if (_safe_location && !_disorder_called)
                {
                    scr_npc_disorder(arg0);
                    _disorder_called = true;
                }
                
                scr_npc_transition_to_enemy(false);
                _any = true;
            }
        }
        
        i--;
    }
    
    return _any;
}
