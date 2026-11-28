function scr_draw_used_arrow()
{
    if (image_angle == (-45 + angle_range))
        draw_sprite_ext(sprite_index, image_index, x, y + 3, 1, 1, -rotation, c_black, 0.3);
    else if (image_angle == (-90 + angle_range))
        draw_sprite_ext(sprite_index, image_index, x - 5, y + 7, 1, 1, -angle_range, c_black, 0.3);
    else
        draw_sprite_ext(sprite_index, image_index, x, y + 3, -1, 1, rotation, c_black, 0.3);
    
    image_xscale = 1;
    image_yscale = 1;
}
