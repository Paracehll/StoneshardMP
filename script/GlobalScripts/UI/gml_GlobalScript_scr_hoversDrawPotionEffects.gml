function scr_hoversDrawPotionEffects(arg0, arg1, arg2, arg3, arg4 = 0.5)
{
    var _effectsArrayHeight = array_height_2d(arg3);
    var _offsetY = 0;
    
    for (var _i = 0; _i < _effectsArrayHeight; _i++)
    {
        scr_drawText(arg0, arg1 + _offsetY, arg3[_i][0], arg3[_i][1], 0, 0, global.f_dmg, arg4);
        _offsetY += arg2;
    }
}
