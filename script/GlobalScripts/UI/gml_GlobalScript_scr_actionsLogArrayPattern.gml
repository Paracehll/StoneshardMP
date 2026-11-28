function scr_actionsLogArrayPattern()
{
    var _delimiter = argument[0];
    var _patternStart = argument[1];
    var _patternEnd = argument[2];
    var _colorsStringsArray = argument[3];
    var _pattern = "";
    
    if (is_array(_colorsStringsArray))
    {
        var _colorsStringsArrayHeight = array_height_2d(_colorsStringsArray);
        _pattern += _patternStart;
        
        for (var _i = 0; _i < _colorsStringsArrayHeight; _i++)
        {
            _pattern += (_colorsStringsArray[_i][0] + _colorsStringsArray[_i][1] + "~/~");
            
            if ((_i + 1) != _colorsStringsArrayHeight)
                _pattern += _delimiter;
        }
        
        _pattern += _patternEnd;
    }
    
    return _pattern;
}
