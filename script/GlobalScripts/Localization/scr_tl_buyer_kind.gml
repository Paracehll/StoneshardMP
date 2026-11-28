function scr_tl_buyer_kind(arg0)
{
    var kind = object_get_name(object_index);
    
    if (arg0 >= 0)
        return kind;
    
    if (variable_instance_exists(id, "category") && is_real(category) && category >= 0 && ds_exists(category, ds_type_list))
    {
        var catSize = ds_list_size(category);
        
        for (var c = 0; c < catSize; c++)
            kind += ("|" + string(ds_list_find_value(category, c)));
    }
    
    if (variable_instance_exists(id, "Material"))
        kind += ("|" + string(Material));
    
    return kind;
}
