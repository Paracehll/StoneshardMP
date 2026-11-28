function scr_stonemod_item_give(arg0, arg1, arg2)
{
    var _given = false;
    
    with (o_inventory)
    {
        var _object = asset_get_index("o_inv_" + arg0);
        
        if (_object >= 0 && object_exists(_object))
        {
            _given = scr_inventory_add_item(_object) != -4;
        }
        else
        {
            var _item = scr_inventory_add_weapon(arg0, arg1);
            
            if (_item != -4)
            {
                _given = true;
                
                if (arg2 != -4)
                {
                    with (_item)
                        ds_map_replace(data, "Duration", arg2);
                }
            }
        }
    }
    
    return _given;
}
