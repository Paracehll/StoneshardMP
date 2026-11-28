event_inherited();

if (foodSpriteIndex != -1)
{
    with (foodContainer)
    {
        draw_sprite_ext(s_point, 0, x, y, guiWidth, guiHeight, 0, make_color_rgb(31, 32, 41), 1);
        draw_sprite_ext(other.foodSpriteIndex, 0, x, y, 1, 1, 0, c_white, 0.4);
    }
}
