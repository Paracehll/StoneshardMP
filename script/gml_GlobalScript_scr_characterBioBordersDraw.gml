function scr_characterBioBordersDraw(arg0, arg1, arg2, arg3, arg4 = 1)
{
    draw_sprite_ext(s_bio_point_shadow, 0, arg0, arg1, arg2, arg4, 0, c_white, 1);
    draw_sprite_ext(s_bio_point_shadow, 0, arg0, (arg1 + arg3) - (2 * arg4), arg2, arg4, 0, c_white, 1);
    draw_sprite_ext(s_bio_point, 0, arg0, arg1, arg4, arg3 - (2 * arg4), 0, c_white, 1);
    draw_sprite_ext(s_bio_point, 0, (arg0 + arg2) - (1 * arg4), arg1, arg4, arg3 - (2 * arg4), 0, c_white, 1);
}
