function scr_bounty_revamp_commission_generate()
{
    var _contract = argument[0];
    
    if (!instance_exists(_contract) || !variable_instance_exists(_contract, "data") || !is_numeric(_contract.data) || !ds_exists(_contract.data, ds_type_map))
        return false;
    
    var _rank_fn = asset_get_index("scr_bounty_shop_get_rank");
    var _rank = (_rank_fn == -1) ? 0 : script_execute(_rank_fn, ds_map_find_value_ext(_contract.data, "bounty_shop_points", 0));
    var _pouch_fn = asset_get_index("scr_bounty_shop_get_pouch_level");
    var _pouch_level = (_pouch_fn == -1) ? 1 : script_execute(_pouch_fn);
    var _factions = ["Brigand", "Proselyte"];
    
    if (_rank >= 3 || _pouch_level >= 3)
        array_push(_factions, "Vampire");
    
    ds_map_set(_contract.data, "bounty_revamp_commission_faction", _factions[irandom(array_length(_factions) - 1)]);
    ds_map_set(_contract.data, "bounty_revamp_commission_min_tier", clamp(max(_pouch_level, floor(_rank / 3) + 1), 1, 3));
    ds_map_set(_contract.data, "bounty_revamp_commission_batch_timestamp", ds_map_find_value_ext(_contract.data, "bounty_shop_restock_timestamp", 0));
    ds_map_set(_contract.data, "bounty_revamp_commission_state", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_kind", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_progress", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_goal", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_reward", 0);
    ds_map_set(_contract.data, "bounty_revamp_commission_schema", 1);
    return true;
}
