function scr_glmap_addSpriteInPaperArray(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    arg4 = scr_normalizeImageIndex(arg3, arg4);
    var spriteName = sprite_get_name(arg3);
    var spritePaperIndex = __asset_get_index(spriteName + "_paper");
    var globalOffsetX = global.border_tl.x * 52;
    var globalOffsetY = global.border_tl.y * 52;
    arg1 -= globalOffsetX;
    arg2 -= globalOffsetY;
    
    if (spritePaperIndex != -1)
        array_insert(arg0, 0, spritePaperIndex, arg4, arg1, arg2, arg7, arg8);
}
