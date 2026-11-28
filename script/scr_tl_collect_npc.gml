function scr_tl_collect_npc(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var gd = arg0;
    var locX = arg1;
    var locY = arg2;
    var table = arg3;
    var comms = arg4;
    var cats = arg5;
    var locMap = arg6;
    
    if (!is_real(gd) || gd < 0 || !ds_exists(gd, ds_type_map))
        return -1;
    
    if (!is_real(locMap) || locMap < 0 || !ds_exists(locMap, ds_type_map))
        return -1;
    
    var snapString = ds_map_find_value(gd, "tl_snapshot");
    
    if (is_undefined(snapString) || !is_string(snapString))
        return -1;
    
    var snap = json_decode(snapString);
    
    if (!is_real(snap) || snap < 0)
        return -1;
    
    var vx = ds_map_find_value_ext(snap, "vx", locX);
    var vy = ds_map_find_value_ext(snap, "vy", locY);
    var econ = scr_globaltile_get("economic_data", vx, vy);
    
    if (is_undefined(econ) || !is_real(econ) || econ < 0 || !ds_exists(econ, ds_type_map))
        econ = -1;
    
    var town = ds_map_find_value_ext(snap, "town", "");
    var homeLoc = ds_map_find_value(locMap, string(vx) + "_" + string(vy));
    
    if (is_struct(homeLoc) && variable_struct_exists(homeLoc, "name"))
        town = string(homeLoc.name);
    
    var snapObj = ds_map_find_value_ext(snap, "object", "");
    
    if (is_real(table) && table >= 0 && ds_exists(table, ds_type_map) && snapObj != "")
    {
        var tableEntry = ds_map_find_value(table, snapObj);
        
        if (!is_undefined(tableEntry) && is_real(tableEntry) && ds_exists(tableEntry, ds_type_map))
        {
            ds_map_replace(snap, "sell", ds_map_find_value_ext(tableEntry, "sell", ""));
            var fillKey = ds_map_find_first(tableEntry);
            
            while (!is_undefined(fillKey))
            {
                if (!ds_map_exists(snap, fillKey))
                    ds_map_add(snap, fillKey, ds_map_find_value(tableEntry, fillKey));
                
                fillKey = ds_map_find_next(tableEntry, fillKey);
            }
        }
    }
    
    var npcName = ds_map_find_value_ext(snap, "name", "");
    
    if (npcName == "")
        npcName = string(ds_map_find_value_ext(snap, "object", "?"));
    
    var row = scr_tl_row(snap, gd, vx, vy, econ, comms, town, npcName, cats);
    var objName = ds_map_find_value_ext(snap, "object", "");
    ds_map_destroy(snap);
    return [row, string(objName)];
}
