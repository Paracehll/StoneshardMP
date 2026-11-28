function scr_actionsLogSleep(arg0, arg1 = false)
{
    var _sleepLog = (arg0 == 0) ? "restSave" : "sleepSave";
    var _wakeLog = (arg0 != 0 && !arg1) ? "sleepWake" : "N/A";
    scr_actionsLog(_sleepLog, [scr_actionsLogGetName(5376)]);
    
    if (arg1)
    {
        scr_random_speech("bedrollAmbush", 100, 5376, true);
        scr_actionsLog("bedrollAmbush", [scr_actionsLogGetName(5376)]);
    }
    else if (scr_globaltile_situation_exists("nightmares"))
    {
        scr_random_speech("nightmaresSleep", 100, 5376, true);
        scr_actionsLog("sleepWakeNightmares", [scr_actionsLogGetName(5376)]);
        _wakeLog = "N/A";
    }
    
    if (_wakeLog != "N/A")
        scr_actionsLog("sleepWake", [scr_actionsLogGetName(5376)]);
}
