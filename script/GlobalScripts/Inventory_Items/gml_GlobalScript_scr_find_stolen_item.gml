function scr_find_stolen_item(arg0 = false)
{
    var _base_price = 0;
    
    with (c_inv_moneybag)
    {
        var _loot_list = ds_map_find_value(data, "lootList");
        var _size = ds_list_size(_loot_list);
        
        for (var i = 0; i < _size; i++)
        {
            var _loot = ds_list_find_value(_loot_list, i);
            var _data = ds_list_find_value(_loot, 1);
            
            if (ds_map_find_value(_data, "HasOwner") == UnknownEnum.Value_2)
            {
                if (!arg0)
                {
                    return true;
                }
                else
                {
                    var _item_id = ds_list_find_value(_loot, 0);
                    var _asset = __asset_get_index(_item_id);
                    var _id = ds_map_find_value(_data, "idName");
                    
                    if (_asset == -1)
                        _base_price += scr_weapon_array_get_simple("Price", _id);
                    else if (_asset == 4776)
                        _base_price += ds_list_find_value(_loot, 6);
                    else
                        _base_price = ds_map_find_value(ds_map_find_value(global.consum_stat_data, _id), "Price");
                }
            }
        }
    }
    
    with (o_inv_slot)
    {
        if (ds_map_find_value(data, "HasOwner") == UnknownEnum.Value_2)
        {
            if (!arg0)
                return true;
            else if (object_index == o_inv_gold)
                _base_price += stack;
            else
                _base_price += base_price;
        }
    }
    
    if (arg0)
    {
        base_price = _base_price;
        var _owner = scr_glmap_getOwnerLocation();
        var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        scr_globalFractionSetCrime(_fraction, scr_globalFraction(_fraction, "Crime Status") + max(math_round(base_price / 100), 1), math_round(-100 - (base_price * 5)), math_round((base_price * 2) + 100), "thievery");
        base_price = 0;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_2 = 2
}
