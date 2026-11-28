function scr_glmap_getRandomPositionInArea(arg0, arg1, arg2, arg3, arg4 = scr_glmap_createFilter())
{
    var tempList = __dsDebuggerListCreate();
    
    for (var _x = arg0; _x < arg2; _x++)
    {
        for (var _y = arg1; _y < arg3; _y++)
        {
            if (scr_glmap_isFreeTile(_x, _y, arg4))
                ds_list_add(tempList, new Vector2(_x, _y));
        }
    }
    
    if (ds_list_size(tempList) != 0)
    {
        var size = ds_list_size(tempList) - 1;
        var result = ds_list_find_value(tempList, irandom(size)).Clone();
        tempList = __dsDebuggerListDestroy(tempList);
        return result;
    }
    else
    {
        tempList = __dsDebuggerListDestroy(tempList);
        return undefined;
    }
}
