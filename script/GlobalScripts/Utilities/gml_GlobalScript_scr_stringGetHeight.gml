function scr_stringGetHeight(arg0, arg1 = global.f_dmg, arg2 = 0.5)
{
    var _height = 0;
    var _previousFont = draw_get_font();
    draw_set_font(arg1);
    _height = string_height(arg0) * arg2;
    draw_set_font(_previousFont);
    return _height;
}
