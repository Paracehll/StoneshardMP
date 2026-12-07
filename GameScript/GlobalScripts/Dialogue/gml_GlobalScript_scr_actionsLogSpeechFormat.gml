function scr_actionsLogSpeechFormat(arg0)
{
    var _length = string_length(arg0);
    var _lastChar = string_char_at(arg0, _length);
    var _dot = scr_actionsLogGetSymbol("dot");
    
    if (_lastChar == _dot)
    {
        var _ellipsis = scr_actionsLogGetSymbol("ellipsis");
        var _ellipsisLength = string_length(_ellipsis);
        var _ellipsisLastChars = string_copy(arg0, (_length - _ellipsisLength) + 1, _ellipsisLength);
        var _ellipsisQuestion = scr_actionsLogGetSymbol("question") + _dot + _dot;
        var _ellipsisExclamation = scr_actionsLogGetSymbol("exclamation") + _dot + _dot;
        _lastChars = string_copy(arg0, _length - 2, 3);
        
        if (_ellipsisLastChars != _ellipsis && _lastChars != _ellipsisQuestion && _lastChars != _ellipsisExclamation)
            arg0 = string_copy(arg0, 1, _length - 1);
    }
    
    _length = string_length(arg0);
    var _openQuote = scr_actionsLogGetSymbol("openQuote");
    var _openQuoteLength = string_length(_openQuote);
    var _closeQuote = scr_actionsLogGetSymbol("closeQuote");
    var _closeQuoteLength = string_length(_closeQuote);
    var _firstChars = string_copy(arg0, 1, _openQuoteLength);
    var _lastChars = string_copy(arg0, (_length - _closeQuoteLength) + 1, _closeQuoteLength);
    
    if (_firstChars != _openQuote)
        arg0 = _openQuote + arg0;
    
    if (_lastChars != _closeQuote)
        arg0 += _closeQuote;
    
    return arg0;
}
