function scr_bounty_shop_add_kill_points()
{
    var _shop_obj = asset_get_index("o_inv_bounty_shop_contract");
    var _ensure = asset_get_index("scr_bounty_shop_item_ensure");
    
    if (_shop_obj == -1 || _ensure == -1)
        return false;
    
    var _tier = max(1, argument[0]);
    var _is_boss = argument[1];
    var _gain = _is_boss ? (5 + (_tier * 3)) : _tier;
    var _equipment_bonus = 0;
    
    with (o_inv_slot)
    {
        if (equipped && variable_instance_exists(id, "data") && ds_exists(data, ds_type_map) && ds_map_find_value_ext(data, "bounty_equipment", false))
            _equipment_bonus = max(_equipment_bonus, ds_map_find_value_ext(data, "bounty_equipment_bonus", 0));
    }
    
    _gain = round(_gain * (1 + clamp(_equipment_bonus, 0, 0.5)) * gml_Script_scr_bounty_get_difficulty_multiplier() * 100) / 100;
    var _updated = false;
    
    with (o_inv_slot)
    {
        if (object_index == _shop_obj && instance_exists(owner) && owner.object_index == o_inventory && !slotDestroyed && script_execute(_ensure, id))
        {
            var _before = ds_map_find_value_ext(data, "bounty_shop_points", 0);
            var _after = min(10000, _before + _gain);
            ds_map_set(data, "bounty_shop_points", _after);
            var _rank_up_fn = asset_get_index("scr_bounty_revamp_rank_up");
            
            if (_rank_up_fn != -1)
                script_execute(_rank_up_fn, id, _before, _after);
            
            script_execute(_ensure, id);
            _updated = _after > _before;
        }
    }
    
    return _updated;
}
