function scr_animation_draw()
{
    if (image_speed)
    {
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 2 * (1 - frac(image_index)) * image_alpha);
        
        if ((image_index + 1) <= image_number)
            draw_sprite_ext(sprite_index, image_index + 1, x, y, image_xscale, image_yscale, image_angle, image_blend, 2 * frac(image_index) * image_alpha);
    }
    else
    {
        draw_self();
    }
}
