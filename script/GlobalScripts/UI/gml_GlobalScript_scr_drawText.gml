function scr_drawText(arg0, arg1, arg2, arg3 = 16777215, arg4 = 0, arg5 = 0, arg6 = global.f_dmg, arg7 = 0.5, arg8 = 1)
{
    var _previousAlignX = draw_get_halign();
    var _previousAlignY = draw_get_valign();
    var _previousFont = draw_get_font();
    var _previousAlpha = draw_get_alpha();
    var _previousColor = draw_get_color();
    draw_set_halign(arg4);
    draw_set_valign(arg5);
    draw_set_alpha(arg8);
    draw_set_font(arg6);
    draw_set_color(c_black);
    draw_text_transformed(arg0 + (2 * arg7), arg1 + (2 * arg7), arg2, arg7, arg7, 0);
    draw_set_color(arg3);
    draw_text_transformed(arg0, arg1, arg2, arg7, arg7, 0);
    draw_set_color(_previousColor);
    draw_set_font(_previousFont);
    draw_set_alpha(_previousAlpha);
    draw_set_valign(_previousAlignX);
    draw_set_halign(_previousAlignY);
}
