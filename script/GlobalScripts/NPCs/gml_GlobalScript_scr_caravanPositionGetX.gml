function scr_caravanPositionGetX()
{
    return (0 || global.playerGridX == -4) ? -1 : ds_map_find_value_ext(global.caravanDataMap, "gridX", -1);
}
