if (instance_exists(owner) && instance_exists(target))
{
    var _x = target.x;
    var _y = target.y;
    var _tile_array = scr_free_tile_array(_x, _y, 4, false, true, true);
    
    if (is_array(_tile_array))
    {
        var _unit_array = choose([3377, 3684, 5492], [3684, 3684, 5492], [3377, 5492, 5492]);
        var _unit_count = array_length(_unit_array);
        
        for (var i = 0; i < _unit_count; i++)
        {
            var _length = array_length(_tile_array);
            
            if (_length == 0)
                break;
            
            var _n = irandom((_length / 2) - 1) * 2;
            var _unit = _unit_array[i];
            var _sprite_index = object_get_sprite(_unit);
            _sprite_index = sprite_get_index(sprite_get_name(_sprite_index) + "_tunneltrough_out", 15943);
            scr_enemy_summon(_x + _tile_array[_n], _y + _tile_array[_n + 1], _unit, _sprite_index, owner, 0.1, false);
            array_delete(_tile_array, _n, 2);
        }
    }
}

event_inherited();
