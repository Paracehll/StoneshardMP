function scr_bounty_revamp_carried_contract()
{
    var _object = asset_get_index("o_inv_bounty_shop_contract");
    var _contract = -4;
    
    with (o_inv_slot)
    {
        if (_contract == -4 && object_index == _object && variable_instance_exists(id, "owner") && instance_exists(owner) && owner.object_index == o_inventory && !variable_instance_get_ext(id, "slotDestroyed", false) && variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map))
            _contract = id;
    }
    
    return _contract;
}
