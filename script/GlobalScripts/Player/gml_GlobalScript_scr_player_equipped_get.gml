function scr_player_equipped_get(arg0, arg1 = 4768)
{
    var _isKey = is_string(arg0);
    var _equippedID = -4;
    
    with (arg1)
    {
        with (children)
        {
            if (_isKey)
                _equippedID = (equipped && (arg0 == "N/A" || ds_map_find_value_ext(data, "idName", "N/A") == arg0)) ? id : -4;
            else
                _equippedID = (equipped && (arg0 == -1 || object_is(object_index, arg0))) ? id : -4;
        }
        
        if (_equippedID != -4)
            break;
    }
    
    return _equippedID;
}
