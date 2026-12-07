function animated_tile_add()
{
    with (global.Animated_Tile_Controller)
    {
        var _non_frame_arg_count = 2;
        var _bg = argument[0];
        var _spd = argument[1];
        var _frame_count = argument_count - _non_frame_arg_count;
        ds_grid_resize(animated_tiles, max(ds_grid_width(animated_tiles), (UnknownEnum.Value_7 + _frame_count) - 1), ds_grid_height(animated_tiles) + 1);
        var _row = ds_grid_height(animated_tiles) - 1;
        ds_grid_set(animated_tiles, UnknownEnum.Value_0, _row, _bg);
        ds_grid_set(animated_tiles, UnknownEnum.Value_1, _row, true);
        ds_grid_set(animated_tiles, UnknownEnum.Value_2, _row, _spd);
        ds_grid_set(animated_tiles, UnknownEnum.Value_3, _row, 0);
        ds_grid_set(animated_tiles, UnknownEnum.Value_4, _row, 1);
        ds_grid_set(animated_tiles, UnknownEnum.Value_5, _row, _frame_count);
        
        for (var _i = 0; _i < _frame_count; _i++)
            ds_grid_set(animated_tiles, 6 + _i, _row, argument[_non_frame_arg_count + _i]);
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_7 = 7
}
