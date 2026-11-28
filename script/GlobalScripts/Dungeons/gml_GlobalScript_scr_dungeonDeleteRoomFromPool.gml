function scr_dungeonDeleteRoomFromPool(arg0, arg1)
{
    var _arraySize = array_length(arg0) - 1;
    
    for (var i = _arraySize; i >= 0; i--)
    {
        if (arg0[i].Role == arg1)
            array_delete(arg0, i, 1);
    }
}
