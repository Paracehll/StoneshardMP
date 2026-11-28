if (actionsLogPickup && !is_load)
{
    if (scr_actionsLogVisible(target))
    {
        var _targetName = scr_actionsLogGetName(target);
        
        if (actionsLogNameEnding)
            _targetName = scr_nameEnding(_targetName);
        
        if (actionsLogInjury)
            scr_actionsLog(actionsLogType, [_targetName, actionsLogBodypart]);
        else
            scr_actionsLog(actionsLogType, [_targetName, scr_actionsLogGetName(id)]);
    }
}
