function animated_tile_disable_all()
{
    with (global.Animated_Tile_Controller)
    {
        for (var _i = 0; _i < ds_grid_height(animated_tiles); _i++)
            ds_grid_set(animated_tiles, UnknownEnum.Value_1, _i, false);
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
