function scr_is_jail()
{
    var _jail = scr_globaltile_get("jail");
    
    if (is_string(_jail))
    {
        if (_jail == room_get_name(room))
            _jail = -4;
        else
            _jail = true;
    }
    else
    {
        _jail = -4;
    }
    
    return _jail;
}
