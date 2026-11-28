function array_qsort(arg0, arg1, arg2)
{
    var _array = arg0;
    var _start = arg1;
    var _end = arg2;
    
    if (_start >= _end)
        exit;
    
    var pivot = array_partition(_array, _start, _end);
    array_qsort(_array, _start, pivot - 1);
    array_qsort(_array, pivot + 1, _end);
}
