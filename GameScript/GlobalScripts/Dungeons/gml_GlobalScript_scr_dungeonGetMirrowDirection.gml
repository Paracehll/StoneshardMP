function scr_dungeonGetMirrowDirection(arg0, arg1 = false)
{
    var _returnDirect = undefined;
    
    if (is_string(arg0))
        arg0 = scr_dungeonGetIndexByName(arg0);
    
    switch (arg0)
    {
        case UnknownEnum.Value_0:
            _returnDirect = UnknownEnum.Value_3;
            break;
        
        case UnknownEnum.Value_2:
            _returnDirect = UnknownEnum.Value_1;
            break;
        
        case UnknownEnum.Value_1:
            _returnDirect = UnknownEnum.Value_2;
            break;
        
        case UnknownEnum.Value_3:
            _returnDirect = UnknownEnum.Value_0;
            break;
    }
    
    if (arg1)
        _returnDirect = scr_dungeonGetNameByIndex(_returnDirect);
    
    return _returnDirect;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
