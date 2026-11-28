function scr_caravanMovementTileHasParking(arg0, arg1)
{
    return (arg0 != ds_map_find_value_ext(global.caravanDataMap, "gridX", -1) || arg1 != ds_map_find_value_ext(global.caravanDataMap, "gridY", -1)) && scr_globaltile_get("Type", arg0, arg1, "N/A") == "Wild" && !scr_glmap_hascollision(arg0, arg1) && !scr_glmap_hasRoad(arg0, arg1) && !scr_glmap_hasWater(arg0, arg1);
}
