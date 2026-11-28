function scr_check_ammunition_type(arg0 = id)
{
    with (arg0)
    {
        var _loot_list = ds_map_find_value(data, "lootList");
        var _size = ds_list_size(_loot_list);
        
        if (_size > 1)
        {
            for (var i = 0; i < (_size - 1); i++)
            {
                var _loot = ds_list_find_value(_loot_list, i);
                var _next_loot = ds_list_find_value(_loot_list, i + 1);
                var _item_data = ds_list_find_value(_loot, 1);
                var _next_item_data = ds_list_find_value(_next_loot, 1);
                
                if (ds_map_find_value(_item_data, "idName") != ds_map_find_value(_next_item_data, "idName"))
                    return true;
            }
        }
    }
    
    return false;
}
