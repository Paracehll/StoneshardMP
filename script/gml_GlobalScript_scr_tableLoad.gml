function scr_tableLoad(arg0)
{
    var _rowsArray = script_execute(arg0);
    var _rowsArrayLength = array_length(_rowsArray);
    var _array = array_create(_rowsArrayLength);
    
    for (var _i = 0; _i < _rowsArrayLength; _i++)
        _array[_i] = string_split_custom(_rowsArray[_i], ";", false, true);
    
    return _array;
}
