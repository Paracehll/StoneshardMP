function scr_drawTextExt(arg0, arg1, arg2, arg3 = 16777215, arg4 = 100, arg5 = 0, arg6 = 0, arg7 = global.f_dmg, arg8 = 0.5, arg9 = -1, arg10 = 1)
{
    var _previousAlignX = draw_get_halign();
    var _previousAlignY = draw_get_valign();
    var _previousFont = draw_get_font();
    var _previousAlpha = draw_get_alpha();
    var _previousColor = draw_get_color();
    draw_set_halign(arg5);
    draw_set_valign(arg6);
    draw_set_alpha(arg10);
    draw_set_font(arg7);
    draw_set_color(c_black);
    draw_text_ext_transformed(arg0 + (2 * arg8), arg1 + (2 * arg8), arg2, arg9, arg4 / arg8, arg8, arg8, 0);
    draw_set_color(arg3);
    draw_text_ext_transformed(arg0, arg1, arg2, arg9, arg4 / arg8, arg8, arg8, 0);
    draw_set_color(_previousColor);
    draw_set_font(_previousFont);
    draw_set_alpha(_previousAlpha);
    draw_set_valign(_previousAlignY);
    draw_set_halign(_previousAlignX);
}
