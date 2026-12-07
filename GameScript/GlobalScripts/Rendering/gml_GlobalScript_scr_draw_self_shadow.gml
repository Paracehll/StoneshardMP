function scr_draw_self_shadow(arg0, arg1, arg2, arg3 = 1, arg4 = 0, arg5 = 0.4, arg6 = true)
{
    if (!arg6 || (isGround == 1 && !hasFootwave && !is_sleeping && (is_life || (!is_life && image_speed == 0))))
    {
        arg4 = (gpu_get_blendmode_normal() == 101) ? color_premultalpha(arg4, arg5) : arg4;
        draw_sprite_ext(arg0, 0, arg1 + (shadow_spr_shift[0] * image_xscale * arg3), arg2 + ((5.5 + shadow_spr_shift[1]) * arg3), image_xscale * arg3, image_yscale * arg3, 0, arg4, arg5);
    }
}
