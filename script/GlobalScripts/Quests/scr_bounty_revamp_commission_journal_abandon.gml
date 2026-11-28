function scr_bounty_revamp_commission_journal_abandon()
{
    if (!variable_global_exists("characterDataMap") || !is_numeric(global.characterDataMap) || !ds_exists(global.characterDataMap, ds_type_map))
        return false;
    
    var _state = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_state", 0);
    var _round = ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_round", 0);
    
    if ((_state != 1 && _state != 2) || _round <= 0)
        return false;
    
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_cancelled_round", _round);
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_state", 4);
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_paused", false);
    var _contract = gml_Script_scr_bounty_revamp_carried_contract();
    
    if (gml_Script_scr_bounty_revamp_commission_journal_valid_contract(_contract))
    {
        gml_Script_scr_bounty_revamp_commission_journal_apply_cancel(_contract);
        var _refresh = asset_get_index("scr_bounty_shop_item_ensure");
        
        if (_refresh != -1)
            script_execute(_refresh, _contract);
    }
    
    gml_Script_scr_bounty_revamp_commission_journal_reset();
    var _journal_refresh = asset_get_index("scr_bounty_revamp_commission_journal_refresh");
    
    if (_journal_refresh != -1)
        script_execute(_journal_refresh);
    
    scr_actionsLogAddMessage((global.language == 3) ? "~y~商会委托已放弃：~/~本次讨伐进度已清除" : "~y~Guild commission abandoned:~/~ progress for this hunt has been cleared");
    return true;
}
