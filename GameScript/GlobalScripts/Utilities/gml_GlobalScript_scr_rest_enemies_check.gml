function scr_rest_enemies_check()
{
    var _available = true;
    
    if (scr_getAgredMobsCount(true))
        _available = false;
    
    if (_available)
    {
        with (o_enemy)
        {
            if (visible && (state == "flee" || state == "attack"))
            {
                _available = false;
                break;
            }
        }
    }
    
    if (!_available)
    {
        scr_actionsLog("restEnemy", [scr_actionsLogGetName(5376)]);
        scr_rest_disable(5376);
    }
    
    return _available;
}
