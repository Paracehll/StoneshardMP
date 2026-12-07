function scr_inv_slot_external_data_add(arg0, arg1)
{
    var _externalData = ds_map_find_value(data, "externalData");
    
    if (__is_undefined(_externalData))
        ds_map_add(data, "externalData", __dsDebuggerMapCreate());
    
    ds_map_add(ds_map_find_value(data, "externalData"), arg0, arg1);
}
