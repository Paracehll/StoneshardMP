function scr_dungeonConnectsParser(arg0)
{
    var _connectsArray = string_split(arg0, ";", true, 100);
    var _connectsArraySize = array_length(_connectsArray);
    var _result = array_create(0);
    
    for (var i = 0; i < _connectsArraySize; i++)
    {
        var _connectorArray = string_split(_connectsArray[i], ",", true, 10);
        var _connectorStruct = new ctr_connectorStruct(real(_connectorArray[UnknownEnum.Value_0]), real(_connectorArray[UnknownEnum.Value_1]), real(_connectorArray[UnknownEnum.Value_2]), _connectorArray[UnknownEnum.Value_3], _connectorArray[UnknownEnum.Value_4], bool(_connectorArray[UnknownEnum.Value_5]), bool(_connectorArray[UnknownEnum.Value_6]), bool(_connectorArray[UnknownEnum.Value_7]), bool(_connectorArray[UnknownEnum.Value_8]), bool(_connectorArray[UnknownEnum.Value_9]));
        array_push(_result, _connectorStruct);
    }
    
    return _result;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9
}
