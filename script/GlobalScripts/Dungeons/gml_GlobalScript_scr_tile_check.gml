function scr_tile_check()
{
    var tile = tile_layer_find(argument[0], argument[1], argument[2]);
    
    if (tile != -1)
    {
        if (tile_get_background(tile) >= argument[3] && tile_get_background(tile) <= argument[4])
            return true;
    }
    
    return false;
}
