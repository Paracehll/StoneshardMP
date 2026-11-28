function scr_glmap_getRandomPosition(arg0, arg1, arg2, arg3 = scr_glmap_createFilter(), arg4 = 4, arg5 = 5, arg6 = 3)
{
    function Sort(arg0)
    {
        array_sort(arg0, function(arg0, arg1)
        {
            return arg0.distance - arg1.distance;
        });
        return arg0;
    }
    
    var isFirstTry = true;
    var count = 0;
    var failCount = 0;
    var poolCoord = Sort(scr_glmap_getCirleCoordinateArray(arg0, arg1, arg2));
    var validCoodr = undefined;
    var validArray = array_create();
    var rndCoord;
    
    do
    {
        if (array_length(poolCoord) == 0)
        {
            arg2 += 2;
            isFirstTry = false;
            poolCoord = Sort(scr_glmap_getCirleCoordinateArray(arg0, arg1, arg2));
            failCount++;
            
            if (failCount > arg6)
                return undefined;
            
            var newCoord = new Vector2(arg0, arg1);
        }
        
        rndCoord = poolCoord[0];
        array_delete(poolCoord, 0, 1);
        
        if (arg2 == 0)
            rndCoord = new Vector2(arg0, arg1);
        
        if (isFirstTry)
        {
            if (scr_glmap_isFreeTile(rndCoord.x, rndCoord.y, arg3) && rndCoord.distance < arg4)
                array_push(validArray, rndCoord);
            
            var arraySize = array_length(validArray);
            
            if (arraySize >= arg5 || (array_length(poolCoord) == 0 && arraySize > 0))
                validCoodr = validArray[irandom(arraySize - 1)];
        }
    }
    until ((isFirstTry && !__is_undefined(validCoodr)) || (!isFirstTry && scr_glmap_isFreeTile(rndCoord.x, rndCoord.y, arg3)));
    
    var _startCoord = new Vector2(arg0, arg1);
    array_push(validArray, _startCoord);
    
    if (isFirstTry)
    {
        if (!__is_undefined(validCoodr) && 0)
        {
            scr_globaltile_set_filter(arg3, validCoodr.x, validCoodr.y);
            scr_globaltile_set_ValidCoordList(validArray, validCoodr.x, validCoodr.y);
        }
        
        return validCoodr;
    }
    else
    {
        if (!__is_undefined(rndCoord) && 0)
        {
            scr_globaltile_set_filter(arg3, rndCoord.x, rndCoord.y);
            scr_globaltile_set_ValidCoordList(validArray, rndCoord.x, rndCoord.y);
        }
        
        return rndCoord;
    }
}
