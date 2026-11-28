function scr_locationRoomEntityTransitionsInstanceGetHash(arg0)
{
    var _hash = "N/A";
    
    with (arg0)
        _hash = object_get_name(object_index) + "_" + string(floor(x)) + "_" + string(floor(y));
    
    return md5_string_utf8_test(_hash);
}
