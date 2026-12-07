function scr_stringGetWidth(arg0, arg1 = global.f_dmg, arg2 = 0.5)
{
    var _width = 0;
    var _previousFont = draw_get_font();
    draw_set_font(arg1);
    _width = string_width(arg0) * arg2;
    draw_set_font(_previousFont);
    return _width;
}
