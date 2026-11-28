function scr_bounty_shop_get_pouch_level()
{
    var _pouch_obj = asset_get_index("o_inv_bounty_moneybag");
    var _level = 1;
    
    with (o_inv_slot)
    {
        if (object_index == _pouch_obj && instance_exists(owner) && owner.object_index == o_inventory && !slotDestroyed)
            _level = max(_level, ds_map_find_value_ext(data, "bp_level", 1));
    }
    
    return clamp(round(_level), 1, 4);
}
