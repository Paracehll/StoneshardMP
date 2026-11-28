function scr_stringGetHeightExt(arg0, arg1 = 100, arg2 = global.f_dmg, arg3 = 0.5, arg4 = -1)
{
    var _height = 0;
    var _previousFont = draw_get_font();
    draw_set_font(arg2);
    _height = string_height_ext(arg0, arg4, arg1 / arg3) * arg3;
    draw_set_font(_previousFont);
    return _height;
}
