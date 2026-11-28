function scr_glmap_addSpriteInList(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    arg4 = scr_normalizeImageIndex(arg3, arg4);
    var globalOffsetX = global.border_tl.x * 52;
    var globalOffsetY = global.border_tl.y * 52;
    var mountSpriteArray = [arg1 - globalOffsetX, arg2 - globalOffsetY, arg3, UnknownEnum.Value_6, arg4, arg7, arg8];
    ds_list_add(arg0, mountSpriteArray);
}

enum UnknownEnum
{
    Value_6 = 6
}
