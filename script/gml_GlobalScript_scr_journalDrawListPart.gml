function scr_journalDrawListPart(arg0, arg1, arg2, arg3, arg4, arg5 = 16777215, arg6 = 16777215, arg7 = -4)
{
    var _iconWidth = sprite_get_width(arg4) * arg3;
    draw_sprite_ext(arg4, 0, arg0, arg1 + (5 * arg3), arg3, arg3, 0, arg6, 1);
    
    if (arg7 != -4)
        draw_sprite_ext(arg7, 0, arg0, arg1 + (5 * arg3), arg3, arg3, 0, c_white, 1);
    
    scr_drawText(arg0 + _iconWidth + (4 * arg3), arg1, arg2, arg5, 0, 0, global.f_dmg, 0.5 * arg3);
}
