function scr_colorTextStringToArray(arg0, arg1, arg2)
{
    var _delimiter = "~";
    var _delimitersCount = string_count(_delimiter, arg0);
    var _array = [];
    var _colorPartsArray = [];
    var _indexArray = 0;
    
    if (_delimitersCount)
    {
        while (_delimitersCount > 0)
        {
            var _delimiterPos = string_pos(_delimiter, arg0);
            
            if (_delimiterPos > 1)
            {
                _colorPartsArray[_indexArray][0] = string_copy(arg0, 1, _delimiterPos - 1);
                _colorPartsArray[_indexArray][1] = arg1;
                arg0 = string_delete(arg0, 1, _delimiterPos - 1);
                _indexArray++;
            }
            else
            {
                var _color = "~";
                arg0 = string_delete(arg0, 1, _delimiterPos);
                _delimiterPos = string_pos(_delimiter, arg0);
                _color += string_copy(arg0, 1, _delimiterPos);
                arg0 = string_delete(arg0, 1, _delimiterPos);
                _delimiterPos = string_pos(_delimiter, arg0);
                
                if (_delimiterPos == 0)
                {
                    _colorPartsArray[_indexArray][0] = string_copy(arg0, 1, string_length(arg0));
                    _colorPartsArray[_indexArray][1] = scr_colorTextGetColor(_color, arg2);
                    arg0 = "";
                }
                else
                {
                    _colorPartsArray[_indexArray][0] = string_copy(arg0, 1, _delimiterPos - 1);
                    _colorPartsArray[_indexArray][1] = scr_colorTextGetColor(_color, arg2);
                    arg0 = string_delete(arg0, 1, _delimiterPos + 2);
                }
                
                _delimitersCount -= 4;
                _indexArray++;
            }
            
            if (_delimitersCount == 0)
            {
                var _stringLength = string_length(arg0);
                
                if (_stringLength)
                {
                    _colorPartsArray[_indexArray][0] = string_copy(arg0, 1, _stringLength);
                    _colorPartsArray[_indexArray][1] = arg1;
                }
            }
        }
    }
    else
    {
        _colorPartsArray[_indexArray][0] = arg0;
        _colorPartsArray[_indexArray][1] = arg1;
    }
    
    _array = scr_colorTextFinalArray(_colorPartsArray);
    return _array;
}
