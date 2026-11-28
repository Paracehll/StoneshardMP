function scr_actionsLogXP(arg0, arg1, arg2)
{
    if (arg2 > 0)
    {
        var _space = scr_actionsLogGetSpace();
        var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
        var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
        var _dot = scr_actionsLogGetSymbol("dot");
        global.actionsLogBuffer = _space + _openRoundBracket + "~y~+" + string(arg2) + _space + scr_actionsLogGetWord("xp") + "~/~" + _closeRoundBracket + _dot;
    }
    else
    {
        global.actionsLogBuffer = scr_actionsLogGetSymbol("dot");
    }
    
    scr_actionsLog(arg0, arg1);
}
