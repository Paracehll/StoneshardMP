event_inherited();

with (consumsContainer)
{
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            for (var _j = 0; _j < guiChildrenCount; _j++)
            {
                with (ds_list_find_value(guiChildrenList, _j))
                {
                    if (!select)
                        draw_sprite_ext(s_point, 0, x - 1, y - 1, sprite_width + 2, sprite_height + 2, 0, make_color_rgb(17, 16, 26), 1);
                }
            }
        }
    }
}
