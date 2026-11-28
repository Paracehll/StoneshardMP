function scr_inventory_add_consum_category(arg0, arg1, arg2 = true, arg3 = -4, arg4 = false, arg5 = false, arg6 = true)
{
    var _consum = scr_weapon_array_get_consum(arg0, arg1, arg2, arg3);
    
    if (_consum != -4)
    {
        var _asset;
        
        if (!arg4)
            _asset = __asset_get_index("o_inv_" + _consum);
        else
            _asset = __asset_get_index("o_loot_" + _consum);
        
        if (!object_exists(_asset))
        {
            __show_debug_message(_consum + "  not exist");
        }
        else if (arg6)
        {
            if (!arg4)
            {
                var _isTreasure = false;
                var _consum_data = ds_map_find_value(global.consum_stat_data, _consum);
                
                if (!__is_undefined(_consum_data))
                    _isTreasure = ds_map_find_value(_consum_data, "Cat") == "treasure";
                
                with (scr_inventory_add_item(_asset, id, -4, true, -4, true, _isTreasure, arg5))
                {
                    identified = true;
                    return id;
                }
            }
            else if (!scr_consum_check_drop_once(_consum))
            {
                scr_loot(_asset, x, y, 100);
            }
        }
        else
        {
            return _asset;
        }
    }
    
    return -4;
}
