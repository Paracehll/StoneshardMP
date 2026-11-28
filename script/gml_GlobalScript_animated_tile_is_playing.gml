function animated_tile_is_playing()
{
    return ds_grid_get(animated_tiles, UnknownEnum.Value_1, argument[0]);
}

enum UnknownEnum
{
    Value_1 = 1
}
