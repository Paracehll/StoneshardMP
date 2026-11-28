function scr_tl_collect_loc(arg0, arg1)
{
    var loc = arg0;
    var seenData = arg1;
    var found = [];
    var foundCount = 0;
    
    if (!is_struct(loc) || !variable_struct_exists(loc, "x") || !variable_struct_exists(loc, "y"))
        return found;
    
    if (!is_real(seenData) || seenData < 0 || !ds_exists(seenData, ds_type_map))
        return found;
    
    var npcData = scr_globaltile_get("npc_data", loc.x, loc.y);
    
    if (is_undefined(npcData) || !is_real(npcData) || npcData < 0 || !ds_exists(npcData, ds_type_map))
        return found;
    
    if (ds_map_exists(seenData, npcData))
        return found;
    
    ds_map_add(seenData, npcData, 1);
    var npcKey = ds_map_find_first(npcData);
    
    while (!is_undefined(npcKey))
    {
        var gd = ds_map_find_value(npcData, npcKey);
        npcKey = ds_map_find_next(npcData, npcKey);
        
        if (is_undefined(gd) || !is_real(gd) || !ds_exists(gd, ds_type_map))
            continue;
        
        var snapString = ds_map_find_value(gd, "tl_snapshot");
        
        if (is_undefined(snapString) || !is_string(snapString))
            continue;
        
        found[foundCount] = [gd, loc.x, loc.y];
        foundCount++;
    }
    
    return found;
}
