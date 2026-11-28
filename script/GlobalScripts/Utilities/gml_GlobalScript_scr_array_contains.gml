function scr_array_contains()
{
    var _array = argument[0];
    var _length = array_length(_array);
    var _argument = 1;
    
    repeat (argument_count - 1)
    {
        var i = _length - 1;
        
        while (i >= 0)
        {
            if (_array[i] == argument[_argument])
                return true;
            
            i--;
        }
        
        _argument++;
    }
    
    return false;
}
