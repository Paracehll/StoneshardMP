if (sprite_index != sprite_array[0])
{
    var _loot_list_size = ds_list_size(loot_list);
    var _sprite_slot = 1;
    
    for (var _i = 0; _i < _loot_list_size; _i++)
    {
        var _loot = ds_list_find_value(loot_list, _i);
        var _object_name = ds_list_find_value(_loot, 0);
        
        if (_object_name == "o_inv_pot" || string_starts_with(_object_name, "o_inv_pot_"))
        {
            _sprite_slot = 0;
            break;
        }
    }
    
    if (array_length(sprite_array) > 0)
    {
        sprite_index = sprite_array[_sprite_slot];
        scr_set_hl();
    }
}
