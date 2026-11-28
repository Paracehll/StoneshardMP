function scr_stringHashLoad(arg0, arg1 = "")
{
    var _stringHashLength = string_length(arg0);
    var _string = "";
    var _hash = "";
    var _stringValid = false;
    
    if (_stringHashLength > 32)
    {
        _string = string_copy(arg0, 1, _stringHashLength - 32);
        _hash = string_copy(arg0, _stringHashLength - 31, 32);
        _stringValid = _hash == md5_string_utf8(_string + arg1);
    }
    
    if (!_stringValid)
        _string = "N/A";
    
    return _string;
}
