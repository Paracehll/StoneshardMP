function scr_mb_bull_ext(arg0, arg1, arg2)
{
    if (speed > 1)
    {
        dist = point_distance(x, y, xprevious, yprevious);
        dire = point_direction(x, y, xprevious, yprevious);
        draw_self();
        
        for (i = 0; i < (dist * arg2); i += 1)
            draw_sprite_ext(sprite_index, -1, arg0 + lengthdir_x(i, dire), arg1 + lengthdir_y(i, dire), image_xscale, image_yscale, image_angle, image_blend, (image_alpha * 1.9) / (i + 1));
    }
    else
    {
        draw_self();
    }
}
