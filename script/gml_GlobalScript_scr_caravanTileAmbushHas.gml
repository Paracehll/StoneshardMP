function scr_caravanMovementTileHasAmbush(arg0, arg1)
{
    return scr_chance_value(25) && scr_glmap_hasRoad(arg0, arg1) && scr_globaltile_get("Type", arg0, arg1, "N/A") == "Wild";
}
