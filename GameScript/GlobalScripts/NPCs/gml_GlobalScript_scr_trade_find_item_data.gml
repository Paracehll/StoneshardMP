function scr_trade_find_item_data(arg0, arg1)
{
    assert(is_numeric(arg1) && object_is_ancestor(arg1, o_inv_slot));
    var _item_name = object_get_name(arg1);
    
    with (arg0)
    {
        var _trade_list = scr_npc_get_global_info("trade_list");
        
        if (is_numeric(_trade_list) && ds_exists(_trade_list, ds_type_list))
        {
            var i = ds_list_size(_trade_list) - 1;
            
            while (i >= 0)
            {
                var _trade_item = ds_list_find_value(_trade_list, i);
                
                if (ds_list_find_value(_trade_item, 0) == _item_name)
                    return ds_list_find_value(_trade_item, 1);
                
                i--;
            }
        }
    }
    
    return undefined;
}
