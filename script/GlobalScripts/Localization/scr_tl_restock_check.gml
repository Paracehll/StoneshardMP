function scr_tl_restock_check(arg0, arg1)
{
    var noted = arg0;
    var silent = arg1;
    
    if (!is_real(noted) || !ds_exists(noted, ds_type_map))
        return 0;
    
    if (!variable_global_exists("locationMap"))
        return 0;
    
    var locMap = global.locationMap;
    
    if (is_undefined(locMap) || !ds_exists(locMap, ds_type_map))
        return 0;
    
    var canLog = !silent && instance_exists(o_actionsLog);
    var shown = 0;
    var seenData = ds_map_create();
    var locKey = ds_map_find_first(locMap);
    
    while (!is_undefined(locKey))
    {
        var loc = ds_map_find_value(locMap, locKey);
        locKey = ds_map_find_next(locMap, locKey);
        
        if (!is_struct(loc))
            continue;
        
        var npcData = scr_globaltile_get("npc_data", loc.x, loc.y);
        
        if (is_undefined(npcData) || !is_real(npcData) || npcData < 0 || !ds_exists(npcData, ds_type_map))
            continue;
        
        if (ds_map_exists(seenData, npcData))
            continue;
        
        ds_map_add(seenData, npcData, 1);
        var npcKey = ds_map_find_first(npcData);
        
        while (!is_undefined(npcKey))
        {
            var gd = ds_map_find_value(npcData, npcKey);
            var currentKey = npcKey;
            npcKey = ds_map_find_next(npcData, npcKey);
            
            if (is_undefined(gd) || !is_real(gd) || !ds_exists(gd, ds_type_map))
                continue;
            
            var snapString = ds_map_find_value(gd, "tl_snapshot");
            
            if (is_undefined(snapString) || !is_string(snapString))
                continue;
            
            var snap = json_decode(snapString);
            
            if (snap < 0)
                continue;
            
            var vx = ds_map_find_value_ext(snap, "vx", loc.x);
            var vy = ds_map_find_value_ext(snap, "vy", loc.y);
            var key = string(vx) + "_" + string(vy) + "_" + string(currentKey);
            var globalRestock = ds_map_find_value_ext(snap, "Global_Restock", 1);
            var full = ds_map_find_value_ext(gd, "is_restock", false) || (globalRestock && ds_map_find_value_ext(gd, "is_settlement_restock", false));
            var restockTime = ds_map_find_value_ext(snap, "Restock_Time", 0);
            var restockStamp = ds_map_find_value(gd, "restock_timestamp");
            
            if (!full && restockTime != 0 && is_real(restockStamp) && restockStamp >= 0)
            {
                var passed = scr_timeGetPassed(restockStamp, 2);
                full = passed > 0 && (restockTime - passed) <= 0;
            }
            
            if (!full && globalRestock)
            {
                var econ = scr_globaltile_get("economic_data", vx, vy);
                var settlementRestock = scr_globaltile_get("Settlement_Restock", vx, vy, 0);
                
                if (!is_undefined(econ) && is_real(econ) && econ >= 0 && ds_exists(econ, ds_type_map) && is_real(settlementRestock) && settlementRestock > 0)
                {
                    var settlementStamp = ds_map_find_value(econ, "Settlement_Restock_Timestamp");
                    
                    if (is_real(settlementStamp))
                        full = scr_timeGetPassed(settlementStamp, 2) >= settlementRestock;
                }
            }
            
            var goldOnly = false;
            
            if (!full)
            {
                goldOnly = ds_map_find_value_ext(gd, "is_restock_gold", false);
                var goldTime = ds_map_find_value_ext(snap, "Gold_Restock_Time", 0);
                var goldStamp = ds_map_find_value(gd, "gold_restock_timestamp");
                
                if (!goldOnly && goldTime != 0 && is_real(goldStamp) && goldStamp >= 0)
                {
                    var goldPassed = scr_timeGetPassed(goldStamp, 2);
                    goldOnly = goldPassed > 0 && (goldTime - goldPassed) <= 0;
                }
            }
            
            var level = full ? 2 : (goldOnly ? 1 : 0);
            var before = ds_map_find_value_ext(noted, key, 0);
            
            if (level > before && canLog)
            {
                var npcName = scr_tl_strip(ds_map_find_value_ext(snap, "name", ""));
                
                if (npcName == "")
                    npcName = string(ds_map_find_value_ext(snap, "object", "?"));
                
                var town = ds_map_find_value_ext(snap, "town", "");
                var homeLoc = ds_map_find_value(locMap, string(vx) + "_" + string(vy));
                
                if (is_struct(homeLoc) && variable_struct_exists(homeLoc, "name"))
                    town = string(homeLoc.name);
                
                town = scr_tl_town(town);
                var line = (town != "") ? scr_tl_tf((level == 2) ? "restocked_town" : "new_gold_town", npcName, town, "") : scr_tl_tf((level == 2) ? "restocked" : "new_gold", npcName, "", "");
                scr_actionsLogUpdate(line);
                shown++;
            }
            
            if (level == 0)
            {
                if (ds_map_exists(noted, key))
                    ds_map_delete(noted, key);
            }
            else
            {
                ds_map_replace(noted, key, level);
            }
            
            ds_map_destroy(snap);
        }
    }
    
    ds_map_destroy(seenData);
    return shown;
}
