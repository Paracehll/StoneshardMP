function scr_globaltile_get_tile_tag(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return "N/A";
    
    if (!scr_isInBoundsPoint(arg0, arg1, 0, 0, global.worldWidth - 1, global.worldHeight - 1))
        return "N/A";
    
    return string(arg0) + "_" + string(arg1);
}
