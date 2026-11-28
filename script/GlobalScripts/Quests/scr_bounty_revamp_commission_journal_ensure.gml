function scr_bounty_revamp_commission_journal_ensure()
{
    if (!variable_global_exists("characterDataMap") || !is_numeric(global.characterDataMap) || !ds_exists(global.characterDataMap, ds_type_map) || !variable_global_exists("questsDataMap") || !is_numeric(global.questsDataMap) || !ds_exists(global.questsDataMap, ds_type_map) || !variable_global_exists("journalDataMap") || !is_numeric(global.journalDataMap) || !ds_exists(global.journalDataMap, ds_type_map))
        return false;
    
    var _lists = ["questsList", "tasksCompletedList", "tasksFailedList"];
    
    for (var _i = 0; _i < array_length(_lists); _i++)
    {
        var _list = ds_map_find_value_ext(global.journalDataMap, _lists[_i], -4);
        
        if (!is_numeric(_list) || !ds_exists(_list, ds_type_list))
            return false;
    }
    
    if (!ds_map_exists(global.questsDataMap, "bounty_revamp_commission"))
        scr_quest_init("bounty_revamp_commission", "bounty_revamp_commission_description", ["bounty_revamp_commission_objective", 8, "bounty_revamp_commission_description", [], "bounty_revamp_commission_return", 1, "bounty_revamp_commission_description", []]);
    
    var _quest = ds_map_find_value_ext(global.questsDataMap, "bounty_revamp_commission", -4);
    
    if (!is_numeric(_quest) || !ds_exists(_quest, ds_type_map))
        return false;
    
    var _tasks = ds_map_find_value_ext(_quest, "Tasks", -4);
    return is_numeric(_tasks) && ds_exists(_tasks, ds_type_list) && ds_list_size(_tasks) >= 10;
}
