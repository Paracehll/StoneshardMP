function scr_glmap_zoneDistribution(arg0, arg1, arg2 = -4, arg3 = true)
{
    var badCount = 0;
    var forestCreate = false;
    var maxForestWieght = UnknownEnum.Value_1;
    var rndCoord = undefined;
    var _sameClass = false;
    
    if (array_length(arg0) == 0)
        arg0 = scr_glmap_createChunkArray();
    
    var startArray = scr_glmap_filterChunkList(arg0, arg1);
    var endArray = [];
    
    if (array_length(startArray) > 0)
    {
        do
        {
            if (array_length(endArray) == 0)
            {
                array_copy(endArray, 0, startArray, 0, array_length(startArray));
                
                if (badCount == 1)
                    arg1[UnknownEnum.Value_1] -= 10;
                
                if (badCount == 2)
                {
                    arg1[UnknownEnum.Value_6] = 0;
                    arg1[UnknownEnum.Value_3] = 0;
                    arg1[UnknownEnum.Value_1] -= 10;
                }
                
                if (badCount == 3)
                {
                    arg1[UnknownEnum.Value_2] = 1;
                    arg1[UnknownEnum.Value_1] = 0;
                }
                
                if (badCount == 4)
                {
                    var _len = array_length(arg1[UnknownEnum.Value_0]);
                    
                    for (var i = 0; i < _len; i++)
                    {
                        if (maxForestWieght < arg1[UnknownEnum.Value_0][i][UnknownEnum.Value_1])
                            maxForestWieght = arg1[UnknownEnum.Value_0][i][UnknownEnum.Value_1];
                        
                        arg1[UnknownEnum.Value_0][i][UnknownEnum.Value_1] = UnknownEnum.Value_0;
                    }
                    
                    var addArray = scr_glmap_filterChunkList(arg0, arg1);
                    array_copy(endArray, 0, addArray, 0, array_length(startArray));
                    forestCreate = true;
                    _sameClass = true;
                }
                
                if (badCount == 5)
                    exit;
                
                badCount++;
            }
            
            if (!_sameClass && arg2 != -4)
            {
                var _len = array_length(endArray) - 1;
                
                for (var i = _len; i >= 0; i--)
                {
                    var _zone = endArray[i];
                    var _array = _zone.classes;
                    _arrayLen = array_length(_array);
                    
                    for (var a = 0; a < _arrayLen; a++)
                    {
                        if (arg2 == _array[a])
                        {
                            array_delete(endArray, i, 1);
                            break;
                        }
                    }
                }
            }
            
            var minIndex = -4;
            var _endArrayLength = array_length(endArray);
            
            if (arg3)
            {
                for (var i = 0; i < _endArrayLength; i++)
                {
                    var _zone = endArray[i];
                    
                    if (minIndex == -4)
                        minIndex = _zone.poi;
                    
                    if (minIndex > _zone.poi)
                        minIndex = _zone.poi;
                }
            }
            else
            {
                minIndex = 999;
            }
            
            var indexList = __dsDebuggerListCreate();
            var _arrayLen = array_length(endArray);
            
            for (var i = 0; i < _arrayLen; i++)
            {
                var _zone = endArray[i];
                
                if (minIndex >= _zone.poi)
                    ds_list_add(indexList, i);
            }
            
            var _indexListSize = ds_list_size(indexList);
            var rndIndex = ds_list_find_value(indexList, irandom(_indexListSize - 1));
            indexList = __dsDebuggerListDestroy(indexList);
            var randomZone = endArray[rndIndex];
            array_delete(endArray, rndIndex, 1);
            var rangeX = randomZone.rangeX;
            var rangeY = randomZone.rangeY;
            var startCoord = new Vector2(rangeX.Min, rangeY.Min);
            var endCoord = new Vector2(rangeX.Max, rangeY.Max);
            startCoord.x = clamp(startCoord.x, 0, global.worldWidth - 1);
            endCoord.x = clamp(endCoord.x, 0, global.worldWidth - 1);
            startCoord.y = clamp(startCoord.y, 0, global.worldHeight - 1);
            endCoord.y = clamp(endCoord.y, 0, global.worldHeight - 1);
            rndCoord = scr_glmap_getRandomPositionInArea(startCoord.x, startCoord.y, endCoord.x, endCoord.y, arg1);
        }
        until (!__is_undefined(rndCoord));
    }
    
    if (forestCreate)
    {
        if (ds_map_find_value(ds_grid_get(global.terrainGrid, rndCoord.x, rndCoord.y), "Forest") == 0)
            ds_map_set(ds_grid_get(global.terrainGrid, rndCoord.x, rndCoord.y), "Forest", maxForestWieght);
    }
    
    if (!__is_undefined(rndCoord) && 0)
        scr_globaltile_set_filter(arg1, rndCoord.x, rndCoord.y);
    
    return rndCoord;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_6 = 6
}
