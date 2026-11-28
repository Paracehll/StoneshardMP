function scr_bounty_revamp_commission_journal_text()
{
    if (!variable_global_exists("characterDataMap") || !is_numeric(global.characterDataMap) || !ds_exists(global.characterDataMap, ds_type_map) || !variable_global_exists("quest_text") || !is_numeric(global.quest_text) || !ds_exists(global.quest_text, ds_type_map))
        return false;
    
    var _chinese = global.language == 3;
    var _kind = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_kind", 0);
    var _goal = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_goal", 1);
    var _state = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_state", 0);
    var _paused = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_paused", false);
    var _objective = _chinese ? "完成商会的讨伐委托" : "Complete the guild's hunting commission";
    
    if (_kind == 1)
    {
        var _faction = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_faction", "Brigand");
        var _name = _faction;
        
        if (_chinese)
        {
            if (_faction == "Brigand")
                _name = "匪徒";
            else if (_faction == "Proselyte")
                _name = "信徒";
            else if (_faction == "Vampire")
                _name = "吸血鬼";
        }
        
        _objective = (_chinese ? "讨伐" : "Defeat ") + _name;
    }
    else if (_kind == 2)
    {
        var _tier = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_min_tier", 1);
        _objective = _chinese ? ("讨伐" + string(_tier) + "阶以上敌人") : ("Defeat Tier " + string(_tier) + "+ enemies");
    }
    else if (_kind == 3)
    {
        _objective = _chinese ? "讨伐一名首领" : "Defeat a boss";
    }
    
    var _description = _chinese ? "赏金商会发来了一份讨伐委托。" : "The Bounty Guild has issued a hunting commission.";
    var _reward = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_reward", 0);
    
    if (_reward > 0)
        _description += ("\n" + (_chinese ? "报酬：" : "Reward: ") + string(_reward) + (_chinese ? "赏金点数。" : " Bounty Points."));
    
    if (_state == 3)
        _description += ("\n" + (_chinese ? "商会已确认战果，报酬已经结清。" : "The guild has confirmed the result and paid the reward."));
    else if (_paused)
        _description += ("\n" + (_chinese ? "契约未随身携带，委托暂缓。取回契约后可继续。" : "The contract is not being carried. This commission is paused until it is recovered."));
    else if (_state == 2)
        _description += ("\n" + (_chinese ? "讨伐已完成，可通过契约向商会交付。" : "The hunt is complete. Contact the guild through the contract to claim the reward."));
    else
        _description += ("\n" + (_chinese ? "随身携带契约，完成讨伐后向商会交付。" : "Carry the contract during the hunt, then report back to the guild."));
    
    ds_map_set(global.quest_text, "bounty_revamp_commission", _chinese ? "商会委托" : "Guild Commission");
    ds_map_set(global.quest_text, "bounty_revamp_commission_description", _description);
    ds_map_set(global.quest_text, "bounty_revamp_commission_objective", _objective);
    ds_map_set(global.quest_text, "bounty_revamp_commission_return", _paused ? (_chinese ? "取回赏金契约" : "Recover the Bounty Contract") : (_chinese ? "通过契约向赏金商会交付" : "Report to the Bounty Guild through the contract"));
    return true;
}
