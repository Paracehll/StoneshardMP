function scr_unit_boulder_is_own(arg0, arg1 = id)
{
    var _result = false;
    
    with (arg0)
    {
        if (instance_exists(owner))
        {
            if (is_player(owner))
                _result = is_player(arg1);
            else
                _result = owner == arg1;
        }
    }
    
    return _result;
}
