function scr_mb_bull(arg0)
{
    if (speed > 1)
    {
        var _dist = point_distance(x, y, xprevious, yprevious);
        var _dire = point_direction(x, y, xprevious, yprevious);
        draw_self();
        
        for (var i = 0; i < (_dist * arg0); i += 1)
            draw_sprite_ext(sprite_index, -1, x + lengthdir_x(i, _dire), y + lengthdir_y(i, _dire), image_xscale, image_yscale, image_angle, image_blend, (image_alpha * 1.9) / (i + 1));
    }
    else
    {
        draw_self();
    }
}
