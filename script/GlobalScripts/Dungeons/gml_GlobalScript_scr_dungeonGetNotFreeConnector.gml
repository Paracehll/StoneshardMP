function scr_dungeonGetNotFreeConnector(arg0)
{
    var _notFreeDirectArray = array_create(0);
    
    for (var k = 0; k < UnknownEnum.Value_4; k++)
    {
        var _name = scr_dungeonGetNameByIndex(k);
        var _dir = ds_map_find_value(arg0, _name);
        
        if (!__is_undefined(_dir))
            array_push(_notFreeDirectArray, _name);
    }
    
    return _notFreeDirectArray;
}

enum UnknownEnum
{
    Value_4 = 4
}
