function scr_tl_item_tags()
{
    var itemTags = "";
    
    if (object_is_ancestor(object_index, o_inv_consum))
    {
        if (variable_instance_exists(id, "idName") && is_string(idName) && variable_global_exists("consum_stat_data"))
        {
            var statData = ds_map_find_value(global.consum_stat_data, idName);
            
            if (!is_undefined(statData) && is_real(statData) && ds_exists(statData, ds_type_map))
                itemTags = ds_map_find_value_ext(statData, "tags", "");
        }
    }
    else if (is_real(data) && ds_exists(data, ds_type_map))
    {
        itemTags = ds_map_find_value_ext(data, "tags", "");
    }
    
    return string_split_custom(string(itemTags), " ");
}
