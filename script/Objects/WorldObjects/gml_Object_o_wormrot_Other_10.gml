var _owner = owner;

with (o_proselyte_worm)
{
    scr_temp_incr_atr("max_hp", 9, -4, id, id);
    scr_temp_incr_atr("Bleeding_Chance", 6, -4, id, id);
    scr_temp_incr_atr("CRT", 6, -4, id, id);
}

with (target)
{
    var _count = 0;
    var _max_corpse = 4;
    
    if (size == "small" || size == "tiny")
        _max_corpse = 2;
    else if (size == "medium")
        _max_corpse = 3;
    
    var _array = scr_free_tile_array(x, y, 1, false);
    scr_animationCreate(x, y, 9798);
    
    if (is_array(_array))
    {
        var _length = array_length(_array);
        
        for (var i = 0; i < _length; i += 2)
        {
            _count++;
            scr_enemy_summon(x + _array[i], y + _array[i + 1], 7416, 8712, _owner);
            
            if (_count >= _max_corpse)
                break;
        }
    }
    
    scr_corpseDestroy();
}

instance_destroy();
