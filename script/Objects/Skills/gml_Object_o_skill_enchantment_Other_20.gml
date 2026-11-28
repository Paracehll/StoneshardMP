event_inherited();

with (o_inv_slot)
{
    if (owner.object_index != o_trade_inventory && is_weapon && ds_map_find_value_ext(data, "identified", false) && !ds_map_find_value_ext(data, "is_cursed", true) && ds_map_find_value_ext(data, "quality", -4) != UnknownEnum.Value_6)
        image_alpha = 1;
    else
        image_alpha = 0.25;
    
    if (image_alpha == 1 && variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map) && ds_map_find_value_ext(data, "bounty_equipment", false))
        image_alpha = 0.25;
    
    can_pick = false;
}

enum UnknownEnum
{
    Value_6 = 6
}
