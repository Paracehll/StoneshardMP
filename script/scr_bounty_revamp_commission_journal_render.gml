function scr_bounty_revamp_commission_journal_render()
{
    if (!gml_Script_scr_bounty_revamp_commission_journal_ensure())
        return false;
    
    var _state = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_state", 0);
    
    if (_state < 1 || _state > 3)
        return false;
    
    gml_Script_scr_bounty_revamp_commission_journal_text();
    var _quest = ds_map_find_value(global.questsDataMap, "bounty_revamp_commission");
    var _round = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_round", 0);
    var _progress = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_progress", 0);
    var _goal = max(1, ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_goal", 1));
    var _paused = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_paused", false);
    var _stamp = string(_round) + ":" + string(_state) + ":" + string(_progress) + ":" + string(_goal) + ":" + string(_paused) + ":" + string(global.language);
    
    if (ds_map_find_value_ext(_quest, "bounty_revamp_round", 0) != _round)
    {
        gml_Script_scr_bounty_revamp_commission_journal_reset();
        ds_map_set(_quest, "bounty_revamp_round", _round);
    }
    else if (ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_render_stamp", "") == _stamp && ds_map_find_value_ext(_quest, "IsStarted", false))
    {
        return true;
    }
    
    var _tasks = ds_map_find_value(_quest, "Tasks");
    ds_list_replace(_tasks, 1, _goal);
    scr_quest_set_progress("bounty_revamp_commission", "bounty_revamp_commission_objective", clamp(_progress, 0, _goal));
    scr_quest_set_progress("bounty_revamp_commission", "bounty_revamp_commission_return", (_state == 3) ? 1 : ((_state == 2) ? 0 : -1));
    ds_map_set(_quest, "CurrentTask", (_state >= 2) ? "bounty_revamp_commission_return" : "bounty_revamp_commission_objective");
    ds_map_set(_quest, "CurrentDescription", "bounty_revamp_commission_description");
    
    if (_state == 3 && ds_map_find_value_ext(_quest, "isComplete", 0) != 1)
        scr_quest_set_complete("bounty_revamp_commission");
    
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_render_stamp", _stamp);
    scr_dialogue_quest_update_journal("bounty_revamp_commission");
    var _journal_refresh = asset_get_index("scr_bounty_revamp_commission_journal_refresh");
    
    if (_journal_refresh != -1)
        script_execute(_journal_refresh);
    
    return true;
}
