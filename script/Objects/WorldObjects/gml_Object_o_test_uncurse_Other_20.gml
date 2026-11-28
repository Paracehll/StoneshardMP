event_inherited();

with (o_inv_slot)
{
    var _quality = ds_map_find_value_ext(data, "quality", -4);
    
    if (owner.object_index != o_trade_inventory && is_weapon && _quality != UnknownEnum.Value_1 && _quality != UnknownEnum.Value_6)
        image_alpha = 1;
    else
        image_alpha = 0.25;
    
    can_pick = false;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_6 = 6
}
