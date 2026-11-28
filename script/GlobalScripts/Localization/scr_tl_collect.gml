function scr_tl_collect(arg0, arg1, arg2)
{
    var comms = arg0;
    var table = arg1;
    var cats = arg2;
    var rows = [];
    var rowCount = 0;
    
    if (!variable_global_exists("playerGridX") || global.playerGridX == -4 || !variable_global_exists("locationMap"))
        return rows;
    
    var locMap = global.locationMap;
    
    if (is_undefined(locMap) || !is_real(locMap) || locMap < 0 || !ds_exists(locMap, ds_type_map))
        return rows;
    
    var seenData = ds_map_create();
    var seenObjects = ds_map_create();
    var locKey = ds_map_find_first(locMap);
    
    while (!is_undefined(locKey))
    {
        var loc = ds_map_find_value(locMap, locKey);
        locKey = ds_map_find_next(locMap, locKey);
        var npcs = scr_tl_collect_loc(loc, seenData);
        var npcCount = array_length(npcs);
        
        for (var n = 0; n < npcCount; n++)
        {
            var npcEntry = npcs[n];
            var res = scr_tl_collect_npc(scr_tl_at(npcEntry, 0, -1), scr_tl_at(npcEntry, 1, 0), scr_tl_at(npcEntry, 2, 0), table, comms, cats, locMap);
            
            if (!is_array(res) || array_length(res) < 2)
                continue;
            
            rows[rowCount] = res[0];
            rowCount++;
            
            if (res[1] != "")
                ds_map_replace(seenObjects, res[1], 1);
        }
    }
    
    if (is_real(table) && table >= 0 && ds_exists(table, ds_type_map))
    {
        var objKey = ds_map_find_first(table);
        
        while (!is_undefined(objKey))
        {
            var currentObj = objKey;
            objKey = ds_map_find_next(table, objKey);
            
            if (ds_map_exists(seenObjects, currentObj))
                continue;
            
            var knownRow = scr_tl_collect_known(currentObj, table, comms, cats);
            
            if (!is_array(knownRow))
                continue;
            
            rows[rowCount] = knownRow;
            rowCount++;
        }
    }
    
    ds_map_destroy(seenData);
    ds_map_destroy(seenObjects);
    return rows;
}
