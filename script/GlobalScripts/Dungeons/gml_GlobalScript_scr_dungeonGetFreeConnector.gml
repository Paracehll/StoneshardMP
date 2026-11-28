function scr_dungeonGetFreeConnector(arg0)
{
    var _freeDirectArray = array_create(0);
    
    for (var k = 0; k < UnknownEnum.Value_4; k++)
    {
        var _name = scr_dungeonGetNameByIndex(k);
        var _dir = ds_map_find_value(arg0, _name);
        
        if (__is_undefined(_dir))
            array_push(_freeDirectArray, _name);
    }
    
    return _freeDirectArray;
}

enum UnknownEnum
{
    Value_4 = 4
}
