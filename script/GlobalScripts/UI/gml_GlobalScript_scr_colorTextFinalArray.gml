function scr_colorTextFinalArray(arg0)
{
    var _colorPartsArrayLength = array_length(arg0);
    var _array = [];
    var _indexArray = 0;
    
    for (var _i = 0; _i < _colorPartsArrayLength; _i++)
    {
        var _text = arg0[_i][0];
        var _color = arg0[_i][1];
        var _lineBreakPartsArray = string_split_custom(_text, "\n", true);
        var _lineBreakPartsArrayLength = array_length(_lineBreakPartsArray);
        
        for (var _j = 0; _j < _lineBreakPartsArrayLength; _j++)
        {
            _array[_indexArray][0] = _lineBreakPartsArray[_j];
            _array[_indexArray][1] = _color;
            _indexArray++;
        }
    }
    
    return _array;
}
