function scr_glmap_getCoordinateInZone(arg0, arg1 = scr_glmap_createFilter())
{
    var _createForest = false;
    var coordList = __dsDebuggerListCreate();
    
    for (var _x = 0; _x < global.worldWidth; _x++)
    {
        for (var _y = 0; _y < global.worldHeight; _y++)
        {
            if (ds_grid_get(arg0, _x, _y) == 1)
                ds_list_add(coordList, new Vector2(_x, _y));
        }
    }
    
    var newCoorArray = scr_list_copy_to_array(coordList);
    var randomCoord;
    
    do
    {
        var size = array_length(newCoorArray) - 1;
        
        if (size <= 0)
        {
            if (!_createForest)
            {
                _createForest = true;
                var _len = array_length(arg1[UnknownEnum.Value_0]);
                var _minForestWeight = UnknownEnum.Value_0;
                
                for (var i = 0; i < _len; i++)
                {
                    if (_minForestWeight < arg1[UnknownEnum.Value_0][i][UnknownEnum.Value_1])
                        _minForestWeight = arg1[UnknownEnum.Value_0][i][UnknownEnum.Value_1];
                    
                    arg1[UnknownEnum.Value_0][i][UnknownEnum.Value_1] = UnknownEnum.Value_0;
                }
                
                if (_minForestWeight == UnknownEnum.Value_0)
                {
                    coordList = __dsDebuggerListDestroy(coordList);
                    return undefined;
                }
                
                newCoorArray = scr_list_copy_to_array(coordList);
            }
            else
            {
                coordList = __dsDebuggerListDestroy(coordList);
                return undefined;
            }
        }
        
        var rnd = irandom_range(0, size);
        randomCoord = newCoorArray[rnd];
        array_delete(newCoorArray, rnd, 1);
    }
    until (scr_glmap_isFreeTile(randomCoord.x, randomCoord.y, arg1));
    
    var newCoord = randomCoord;
    coordList = __dsDebuggerListDestroy(coordList);
    
    if (_createForest)
        scr_glmap_addForest(newCoord.x, newCoord.y);
    
    return newCoord;
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
