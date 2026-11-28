function scr_dungeonHasRoomInPool(arg0, arg1)
{
    var _arraySize = array_length(arg0);
    
    for (var i = 0; i < _arraySize; i++)
    {
        if (arg0[i].Role == arg1)
            return true;
    }
    
    return false;
}
