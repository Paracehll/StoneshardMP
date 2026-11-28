function scr_tl_buyer_key()
{
    var units = 1;
    
    if (can_stack && is_real(stack) && stack > 0)
        units = stack;
    
    var key = string(id) + "|" + object_get_name(object_index) + "|" + string(units);
    
    if (is_real(data) && ds_exists(data, ds_type_map))
        key += ("|" + string(ds_map_find_value_ext(data, "Duration", 0)) + "|" + string(ds_map_find_value_ext(data, "quality", 0)) + "|" + string(ds_map_find_value_ext(data, "identified", true)) + "|" + string(ds_map_find_value_ext(data, "is_cursed", false)) + "|" + string(ds_map_find_value_ext(data, "HasOwner", 0)));
    
    if (variable_instance_exists(id, "charge"))
        key += ("|" + string(charge));
    
    return key;
}
