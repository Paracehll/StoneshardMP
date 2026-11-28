function scr_globaltile_situation_end(arg0, arg1, arg2, arg3)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _situationKey = ds_map_find_value(arg1, "key");
    __show_debug_message("[SETTLEMENT SITUATION] End " + _situationKey + " on " + scr_globaltile_get("Location", arg2, arg3, "N/A") + " [" + string(arg2) + ", " + string(arg3) + "]");
    scr_settlementRestock(scr_globaltile_get("Location", arg2, arg3, "N/A"), true, false, false);
    scr_locationRoomPresetDelete(scr_locationGenerateTag(arg2, arg3), scr_locationRoomGenerateTagGlobal(), _situationKey);
    
    switch (_situationKey)
    {
        case "fair":
            break;
        
        case "fleaMarket":
            break;
        
        case "bloom":
            break;
        
        case "rut":
            break;
        
        case "competition":
            break;
        
        case "pilgrimage":
            break;
        
        case "occultConsilium":
            break;
        
        case "reinforcements":
            break;
        
        case "gathering":
            break;
        
        case "dangerousRoads":
            break;
        
        case "pest":
            break;
        
        case "nightmares":
            break;
        
        case "delayedSupplies":
            break;
        
        case "disruptedLogistics":
            break;
        
        case "shortage":
            break;
    }
}
