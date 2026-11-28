if (instance_exists(owner))
{
    ds_map_replace(data, "DMG_Rec", -math_round(0.5 * owner.Vitality));
    ds_map_replace(data, "HP", math_round(owner.WIL + 5));
    ds_map_replace(data, "Fortitude", math_round(0.5 * owner.Vitality));
}

event_inherited();
