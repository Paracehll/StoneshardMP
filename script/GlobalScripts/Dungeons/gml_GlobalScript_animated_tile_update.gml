function animated_tile_update()
{
    with (global.Animated_Tile_Controller)
    {
        for (var _i = 0; _i < ds_grid_height(animated_tiles); _i++)
        {
            if (choose(0, 1))
            {
                ds_grid_add(animated_tiles, UnknownEnum.Value_3, _i, animated_tile_get_animation_speed(_i));
                
                if (floor(animated_tile_get_current_frame(_i)) >= animated_tile_get_next_frame(_i))
                {
                    ds_grid_add(animated_tiles, UnknownEnum.Value_4, _i, 1);
                    background_assign(animated_tile_get_background(_i), animated_tile_get_current_background(_i));
                }
            }
        }
    }
}

enum UnknownEnum
{
    Value_3 = 3,
    Value_4
}
