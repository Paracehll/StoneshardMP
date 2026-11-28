function scr_shadow(arg0)
{
    draw_sprite_ext(sprite_index, image_index, x + arg0, y + arg0, image_xscale, image_yscale, image_angle, c_black, 0.45 * image_alpha);
    draw_self();
}
