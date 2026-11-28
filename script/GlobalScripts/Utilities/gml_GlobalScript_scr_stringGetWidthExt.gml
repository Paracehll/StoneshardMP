function scr_stringGetWidthExt(arg0, arg1 = 100, arg2 = global.f_dmg, arg3 = 0.5, arg4 = -1)
{
    var _width = 0;
    var _previousFont = draw_get_font();
    draw_set_font(arg2);
    _width = string_width_ext(arg0, arg4, arg1 / arg3) * arg3;
    draw_set_font(_previousFont);
    return _width;
}
