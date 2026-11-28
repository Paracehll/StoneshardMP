function scr_tl_table_load()
{
    var root = json_decode(scr_tl_table());
    
    if (root < 0)
        return -1;
    
    var defaults = ds_map_find_value(root, "defaults");
    var traders = ds_map_find_value(root, "traders");
    
    if (is_undefined(defaults) || is_undefined(traders))
        return root;
    
    var objKey = ds_map_find_first(traders);
    
    while (!is_undefined(objKey))
    {
        var entry = ds_map_find_value(traders, objKey);
        objKey = ds_map_find_next(traders, objKey);
        var defKey = ds_map_find_first(defaults);
        
        while (!is_undefined(defKey))
        {
            if (!ds_map_exists(entry, defKey))
                ds_map_add(entry, defKey, ds_map_find_value(defaults, defKey));
            
            defKey = ds_map_find_next(defaults, defKey);
        }
    }
    
    return root;
}
