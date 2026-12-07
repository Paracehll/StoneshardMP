function scr_is_rest(arg0 = id)
{
    var _rest = false;
    
    with (arg0)
    {
        if (object_is_ancestor(object_index, o_player))
        {
            with (o_Meditative_Attitude)
                _rest = is_activate;
        }
    }
    
    return _rest;
}
