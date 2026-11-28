function scr_tl_collect_known(arg0, arg1, arg2, arg3)
{
    var currentObj = arg0;
    var table = arg1;
    var comms = arg2;
    var cats = arg3;
    
    if (!is_real(table) || table < 0 || !ds_exists(table, ds_type_map))
        return -1;
    
    var entry = ds_map_find_value(table, currentObj);
    
    if (is_undefined(entry) || !is_real(entry) || !ds_exists(entry, ds_type_map))
        return -1;
    
    var townName = ds_map_find_value_ext(entry, "town", "");
    var townLoc = scr_glmap_getLocation(townName);
    
    if (!is_struct(townLoc))
        return -1;
    
    var tx = townLoc.x;
    var ty = townLoc.y;
    var tEcon = scr_globaltile_get("economic_data", tx, ty);
    
    if (is_undefined(tEcon) || !is_real(tEcon) || tEcon < 0 || !ds_exists(tEcon, ds_type_map))
        tEcon = -1;
    
    var tGd = -1;
    var tNpcData = scr_globaltile_get("npc_data", tx, ty);
    
    if (!is_undefined(tNpcData) && is_real(tNpcData) && tNpcData >= 0 && ds_exists(tNpcData, ds_type_map))
    {
        var found = ds_map_find_value(tNpcData, ds_map_find_value_ext(entry, "id_name", currentObj));
        
        if (!is_undefined(found) && is_real(found) && ds_exists(found, ds_type_map))
            tGd = found;
    }
    
    var tName = "";
    var nameIndex = ds_map_find_value_ext(entry, "name_index", -1);
    
    if (variable_global_exists("npc_constant_name") && is_real(global.npc_constant_name) && ds_exists(global.npc_constant_name, ds_type_list))
    {
        if (nameIndex >= 0 && nameIndex < ds_list_size(global.npc_constant_name))
            tName = string(ds_list_find_value(global.npc_constant_name, nameIndex));
    }
    
    if (tName == "" && tGd != -1 && variable_global_exists("npc_names") && is_real(global.npc_names) && ds_exists(global.npc_names, ds_type_list))
    {
        var randomIndex = ds_map_find_value_ext(tGd, "name_index", -1);
        
        if (is_real(randomIndex) && randomIndex >= 0 && randomIndex < ds_list_size(global.npc_names))
            tName = string(ds_list_find_value(global.npc_names, randomIndex));
    }
    
    if (tName == "")
    {
        var occ = ds_map_find_value_ext(entry, "occupation", "");
        tName = (occ != "") ? scr_tl_occ(occ) : currentObj;
    }
    
    return scr_tl_row(entry, tGd, tx, ty, tEcon, comms, string(townLoc.name), tName, cats);
}
