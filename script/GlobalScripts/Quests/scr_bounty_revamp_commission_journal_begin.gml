function scr_bounty_revamp_commission_journal_begin()
{
    var _contract = argument[0];
    
    if (!gml_Script_scr_bounty_revamp_commission_journal_valid_contract(_contract) || !gml_Script_scr_bounty_revamp_commission_journal_ensure())
        return false;
    
    var _round = max(ds_map_find_value_ext(global.characterDataMap, "bounty_revamp_journal_serial", 0), ds_map_find_value_ext(_contract.data, "bounty_revamp_commission_round", 0)) + 1;
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_serial", _round);
    ds_map_set(global.characterDataMap, "bounty_revamp_journal_round", _round);
    ds_map_set(_contract.data, "bounty_revamp_commission_round", _round);
    gml_Script_scr_bounty_revamp_commission_journal_reset();
    var _sync = asset_get_index("scr_bounty_revamp_commission_journal_sync");
    return _sync != -1 && script_execute(_sync, _contract);
}
