function scr_suspicious()
{
    if (state != "alarm" && state != "search")
    {
        scr_stateIndicatorDestroy(id);
        scr_stateIndicatorCreate(5641, id);
        
        if (scr_actionsLogVisible())
            scr_actionsLog("enemyAlarm", [scr_actionsLogGetName(id), scr_actionsLogGetWord("alarm"), scr_actionsLogGetDirection(5376, id)]);
    }
    
    suspicious_text = ds_list_find_value(global.other_hover, 36);
}
