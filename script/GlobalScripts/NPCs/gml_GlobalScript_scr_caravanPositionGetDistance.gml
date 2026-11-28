function scr_caravanPositionGetDistance(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _caravanGridX = scr_caravanPositionGetX();
    var _caravanGridY = scr_caravanPositionGetY();
    
    if (_caravanGridX == -1 || _caravanGridY == -1)
        return 999999;
    else
        return scr_tile_distance_xy(arg0, arg1, _caravanGridX, _caravanGridY, true);
}
