function scr_glmap_addSpriteInArray(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    arg4 = scr_normalizeImageIndex(arg3, arg4);
    var globalOffsetX = global.border_tl.x * 52;
    var globalOffsetY = global.border_tl.y * 52;
    arg1 -= globalOffsetX;
    arg2 -= globalOffsetY;
    array_insert(arg0, 0, arg3, arg4, arg1, arg2, arg7, arg8);
}
