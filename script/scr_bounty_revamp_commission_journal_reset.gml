function scr_bounty_revamp_commission_journal_reset()
{
    if (!gml_Script_scr_bounty_revamp_commission_journal_ensure())
        return false;
    
    var _quest = ds_map_find_value(global.questsDataMap, "bounty_revamp_commission");
    var _tasks = ds_map_find_value(_quest, "Tasks");
    ds_map_set(_quest, "CurrentTask", "N/A");
    ds_map_set(_quest, "CurrentDescription", "N/A");
    ds_map_set(_quest, "IsStarted", false);
    ds_map_set(_quest, "isComplete", 0);
    ds_map_set(_quest, "currentTimestamp", -4);
    ds_map_set(_quest, "StartedAtTimestamp", -4);
    ds_map_set(_quest, "CompletedAtTimestamp", -4);
    ds_list_replace(_tasks, 2, -1);
    ds_list_replace(_tasks, 7, -1);
    var _lists = ["questsList", "tasksCompletedList", "tasksFailedList"];
    
    for (var _i = 0; _i < array_length(_lists); _i++)
        scr_journalTaskDelete(ds_map_find_value(global.journalDataMap, _lists[_i]), "bounty_revamp_commission");
    
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_render_stamp", "");
    
    with (o_diary)
    {
        if (map == _quest)
        {
            alarm[0] = -1;
            
            if (!hasNext || mapNext == _quest)
            {
                mapNext = -4;
                questNext = false;
                newestNext = false;
            }
            
            event_perform(ev_alarm, 0);
        }
        else if (mapNext == _quest)
        {
            alarm[0] = -1;
            
            if (map != -4)
            {
                mapNext = map;
                questNext = quest;
                newestNext = newest;
                event_perform(ev_alarm, 0);
            }
            else
            {
                mapNext = -4;
                questNext = false;
                newestNext = false;
                hasNext = false;
            }
        }
    }
    
    if (ds_map_find_value_ext(global.journalDataMap, "diaryQuest", false) && ds_map_find_value_ext(global.journalDataMap, "diaryTask", "") == "bounty_revamp_commission")
    {
        ds_map_set(global.journalDataMap, "diaryTask", -4);
        ds_map_set(global.journalDataMap, "diaryQuest", false);
    }
    
    return true;
}
