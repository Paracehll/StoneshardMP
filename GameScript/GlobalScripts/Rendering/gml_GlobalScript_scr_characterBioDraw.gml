function scr_characterBioDraw(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10 = 1)
{
    scr_characterBioBordersDraw(arg0, arg1, arg2, arg3, arg10);
    arg0 += (1 * arg10);
    arg1 += (1 * arg10);
    arg2 -= (2 * arg10);
    var _offsetY = 0;
    scr_drawCharacterHeader(arg0 + arg7, arg1 + _offsetY, arg4, arg2 - (arg7 * 2), arg6, 1, arg10);
    _offsetY += arg6;
    scr_drawTextExt(arg0 + arg7 + arg8, arg1 + _offsetY, arg5, make_colour_rgb(149, 121, 106), arg9, 0, 0, global.f_dmg, 0.5 * arg10);
}
