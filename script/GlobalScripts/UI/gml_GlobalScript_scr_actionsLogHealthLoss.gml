function scr_actionsLogHealthLoss(arg0, arg1, arg2, arg3 = false, arg4 = "N/A", arg5 = "N/A")
{
    if (arg4 == "N/A")
        arg4 = scr_actionsLogGetName(arg0);
    
    if (arg5 == "N/A")
        arg5 = scr_actionsLogGetName(arg1);
    
    if (arg2 > 0)
    {
        var _damageString = scr_colorTextStringColorTagApply(arg2, "~w~");
        
        if (arg3)
        {
            global.actionsLogBuffer = scr_actionsLogGetSymbol("dot");
            scr_actionsLog("healthLossPure", [arg5, _damageString, arg4]);
        }
        else
        {
            var _targetBodypartName = scr_actionsLogGetTargetBodypart(arg1);
            
            if (_targetBodypartName != "N/A")
                scr_actionsLog("healthLoss", [arg5, _damageString, _targetBodypartName, arg4]);
            else
                scr_actionsLog("durabilityLoss", [arg5, _damageString, arg4]);
        }
    }
    else
    {
        scr_actionsLog("noDamage", [arg5, arg4]);
    }
}
