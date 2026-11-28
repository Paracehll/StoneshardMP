function scr_colorTextStringPrepare(arg0, arg1, arg2, arg3)
{
    var _partsArray = string_split_custom(arg0, "\n", true);
    var _partsArrayLength = array_length(_partsArray);
    var _finalText = "";
    
    for (var _i = 0; _i < _partsArrayLength; _i++)
    {
        var _textPart = _partsArray[_i];
        
        if (_textPart == "\n")
            _finalText += "\n";
        else
            _finalText += scr_colorTextStringInsertLineBreaks(_textPart, arg1, arg2, arg3);
    }
    
    return _finalText;
}
