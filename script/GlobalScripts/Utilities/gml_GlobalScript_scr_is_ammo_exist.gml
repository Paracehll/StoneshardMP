function scr_is_ammo_exist(arg0 = 1)
{
    with (o_inv_quiver_parent)
    {
        if (equipped)
        {
            if (object_is(object_index, 5039))
            {
            }
            else
            {
                var _loot_list = ds_map_find_value(data, "lootList");
                var _size = ds_list_size(_loot_list);
                
                if (_size > 0)
                {
                    var _arrow_count = 0;
                    
                    for (var i = 0; i < _size; i++)
                    {
                        var _loot = ds_list_find_value(_loot_list, i);
                        _arrow_count += ds_list_find_value(_loot, 6);
                        
                        if (_arrow_count >= arg0)
                            return true;
                    }
                }
            }
        }
    }
    
    with (o_inv_arrows_parent)
    {
        if (equipped && stack >= arg0)
            return true;
    }
    
    with (o_inv_sling_ammo_parent)
    {
        if (equipped && stack >= arg0)
            return true;
    }
    
    return false;
}
