function scr_nameEnding()
{
    var _name = argument[0];
    
    if (global.language == 2)
    {
        var _lastChar = string_char_at(_name, string_length(_name));
        
        if (_lastChar == "s")
            _name += "'";
        else
            _name += "'s";
    }
    
    return _name;
}
