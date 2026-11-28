function scr_items_asset_init()
{
    global.weapons_asset_data = __dsDebuggerMapCreate();
    var size = ds_map_size(global.weapons_stat);
    var key = ds_map_find_first(global.weapons_stat);
    
    for (var i = 0; i < size; i++)
    {
        var _data = __dsDebuggerMapCreate();
        var _inv_sprite = scr_weapon_id("s_inv_", key);
        ds_map_add(_data, "inv_sprite", _inv_sprite);
        ds_map_add(_data, "char_sprite", scr_weapon_id("s_char_", key));
        ds_map_add(_data, "char_upper_sprite", scr_weapon_id("s_char_upper_", key));
        ds_map_add(_data, "loot_sprite", scr_weapon_id("s_loot_", key));
        ds_map_add(_data, "corpse_sprite", scr_weapon_id("s_corpse_", key));
        ds_map_add(_data, "equipped_sprite", __asset_get_index(sprite_get_name(_inv_sprite) + "_equipped"));
        var _armor_type = ds_map_find_value(ds_map_find_value(global.weapons_stat, key), "class");
        var _material = ds_map_find_value(ds_map_find_value(global.weapons_stat, key), "Mat");
        var _type = ds_map_find_value(ds_map_find_value(global.weapons_stat, key), "Slot");
        var _snd = ds_map_find_value(ds_map_find_value(global.weapons_stat, key), "audio");
        var _snd_name = "";
        
        if (_snd == "" || __is_undefined(_snd))
        {
            if (!__is_undefined(_armor_type))
            {
                var _first_char = string_char_at(_material, 1);
                _snd_name = _type + "_" + _armor_type + "_" + string_replace(_material, _first_char, string_upper(_first_char));
            }
            else
            {
                _snd_name = _type + "_" + _material;
            }
        }
        else
        {
            _snd_name = _type + "_" + _snd;
        }
        
        ds_map_add(_data, "pickup_sound", __asset_get_index("snd_pick_" + _snd_name));
        ds_map_add(_data, "drop_gui_sound", __asset_get_index("snd_drop_" + _snd_name));
        ds_map_add_map(global.weapons_asset_data, key, _data);
        key = ds_map_find_next(global.weapons_stat, key);
    }
}

function scr_item_get_asset(arg0, arg1)
{
    var _data = ds_map_find_value(global.weapons_asset_data, arg0);
    
    if (!__is_undefined(_data))
        return ds_map_find_value(_data, arg1);
    
    return -4;
}
