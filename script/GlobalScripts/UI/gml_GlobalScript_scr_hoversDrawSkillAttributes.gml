function scr_hoversDrawSkillAttributes(arg0, arg1, arg2, arg3, arg4, arg5 = 0.5)
{
    var _attributesArrayLength = array_length(arg4);
    var _offsetY = 0;
    
    for (var _i = 0; _i < _attributesArrayLength; _i += 3)
    {
        scr_drawText(arg0, arg1 + _offsetY, arg4[_i], 16777215, 0, 0, global.f_dmg, arg5);
        scr_drawText(arg0 + arg2, arg1 + _offsetY, arg4[_i + 1], arg4[_i + 2], 2, 0, global.f_dmg, arg5);
        _offsetY += arg3;
    }
}
