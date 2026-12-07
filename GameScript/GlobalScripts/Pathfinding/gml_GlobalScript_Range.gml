function Range(arg0, arg1) constructor
{
    static ToSequence = function()
    {
        var _size = floor((Max - Min) + 1);
        var _array = array_create(_size, Min);
        
        for (var i = 0; i < _size; i++)
            _array[i] += i;
        
        return _array;
    };
    
    static ToRandomSequence = function()
    {
        return array_shuffle(ToSequence());
    };
    
    static Clone = function()
    {
        return new Range(Min, Max);
    };
    
    Min = arg0;
    Max = arg1;
}
