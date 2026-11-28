function scr_inv_slot_external_data_get()
{
    var _dataKey = "externalData";
    
    if (argument_count > 1)
        _dataKey = argument[1];
    
    if (__is_undefined(ds_map_find_value(data, _dataKey)))
        return undefined;
    
    return ds_map_find_value(ds_map_find_value(data, _dataKey), argument[0]);
}
