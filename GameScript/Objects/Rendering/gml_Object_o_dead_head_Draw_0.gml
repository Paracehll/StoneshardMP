if (sprite_exists(sprite_index))
{
    draw_sprite_ext(sprite_index, image_index, x, ystart + 4, image_xscale, 0.3, 0, c_black, 0.3);
    draw_self();
}
