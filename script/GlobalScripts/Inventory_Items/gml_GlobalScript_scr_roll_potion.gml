function scr_roll_potion()
{
    if (is_new)
    {
        identified = false;
        
        if (instance_exists(owner) && owner.object_index == o_trade_inventory)
            identified = true;
        
        ds_map_add(data, "identified", identified);
        ds_map_add_list(data, "Main", __dsDebuggerListCreate());
        var _atrdlist = __dsDebuggerListCreate();
        ds_map_add_list(data, "atrdlist", _atrdlist);
        Arrname = undefined;
        desc = undefined;
        text_effect = undefined;
        var n = 1;
        var rep = 100;
        preload = false;
        
        while (ds_list_size(_atrdlist) < n && rep > 0)
        {
            var _potion_array = tag_get_asset_ids("potion_eff", 6);
            var effect = _potion_array[irandom(array_length(_potion_array) - 1)];
            var sName = script_get_name(effect);
            
            if (string_count("good", sName) || scr_chance_value(25))
            {
                if (ds_list_size(_atrdlist) > 0)
                {
                    if (ds_list_find_index(_atrdlist, sName) < 0)
                    {
                        var spam = false;
                        var _size = ds_list_size(_atrdlist);
                        
                        for (var j = 0; j < _size; j++)
                        {
                            var prev_name = ds_list_find_value(_atrdlist, j);
                            var num = scr_array_get_num(global.potion_block, prev_name);
                            
                            if (spam)
                                break;
                            
                            var _lenght = array_length(global.potion_block[num]);
                            
                            for (var i = 2; i < _lenght; i++)
                            {
                                if (sName == global.potion_block[num][i])
                                {
                                    spam = true;
                                    break;
                                }
                            }
                        }
                        
                        if (!spam)
                            ds_list_add(_atrdlist, sName);
                    }
                }
                else
                {
                    ds_list_add(_atrdlist, sName);
                }
            }
            
            rep--;
        }
    }
    else if (__is_undefined(ds_map_find_value(data, "atrdlist")))
    {
        instance_destroy();
        exit;
    }
    
    scr_potion_set_param();
    identified = ds_map_find_value(data, "identified");
}
