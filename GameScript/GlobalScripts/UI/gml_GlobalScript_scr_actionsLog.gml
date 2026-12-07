global.actionsLogTurnsLine = false;

function scr_actionsLog(arg0, arg1)
{
    var _battlePassed = true;
    
    if (global.actionsLogBattle)
    {
        with (o_player)
        {
            if (in_battle && ds_list_find_index(global.actionsLogBattleExcluded, arg0) != -1)
                _battlePassed = false;
        }
    }
    
    if (!_battlePassed)
    {
        global.actionsLogBuffer = "";
        exit;
    }
    
    var _pattern = scr_actionsLogGetPattern(arg0);
    var _log = "N/A";
    
    if (global.actionsLogBuffer != "")
    {
        _pattern = _pattern + global.actionsLogBuffer;
        global.actionsLogBuffer = "";
    }
    
    _log = scr_colorTextStringPlaceholdersReplace(_pattern, arg1, "$", true);
    
    if (global.language == 6)
        _log = scr_dialog_text_choose_gender(_log);
    
    scr_actionsLogUpdate(_log);
}
