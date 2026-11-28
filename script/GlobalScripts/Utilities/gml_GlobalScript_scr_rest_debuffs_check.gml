function scr_rest_debuffs_check(arg0 = true)
{
    var _debuffsArray = [6038, 5921, 6042, 6026, 6032, 5950];
    var _debuffsArrayLength = array_length(_debuffsArray);
    var _available = true;
    
    with (o_player)
    {
        if (scr_instance_exists_in_list(5925))
            return _available;
        
        for (var _i = 0; _i < _debuffsArrayLength; _i++)
        {
            if (scr_instance_exists_in_list(_debuffsArray[_i]))
            {
                _available = false;
                break;
            }
        }
    }
    
    if (!_available && arg0)
    {
        scr_actionsLog("restThreat", [scr_actionsLogGetName(5376)]);
        scr_rest_disable(5376);
    }
    
    return _available;
}
