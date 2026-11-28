function scr_bs_import()
{
    if (bs_seed == -1 || !scr_bs_can_use())
        return false;
    
    if (!scr_bs_is_map(bs_track))
        scr_bs_track_init();
    
    if (!scr_bs_is_map(bs_track) || !scr_bs_is_map(bs_objkey))
        return false;
    
    ds_map_clear(bs_prior);
    
    if (!variable_global_exists("characterDataMap") || !scr_bs_is_map(global.characterDataMap))
        return false;
    
    var typeList = ds_map_find_value(global.characterDataMap, "enemyTypeList");
    
    if (is_undefined(typeList) || !is_real(typeList) || !ds_exists(typeList, ds_type_list))
        return true;
    
    var changed = false;
    var n = ds_list_size(typeList);
    
    for (var i = 0; i < n; i++)
    {
        var objName = ds_list_find_value(typeList, i);
        
        if (!is_string(objName))
            continue;
        
        var key = ds_map_find_value(bs_objkey, objName);
        
        if (!is_string(key))
            continue;
        
        ds_map_set(bs_prior, key, 1);
        
        if (!ds_map_exists(bs_kills, key))
        {
            ds_map_set(bs_kills, key, 0);
            changed = true;
        }
    }
    
    bs_data_ver++;
    
    if (changed)
    {
        bs_dirty = true;
        
        if (bs_save_timer <= 0)
            bs_save_timer = 600;
    }
    
    return true;
}
