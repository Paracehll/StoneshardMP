if (instance_exists(owner))
{
    ds_map_replace(data, "HP", math_round(-7 + owner.Vitality));
    ds_map_replace(data, "Regen_MP", math_round(0.5 * owner.WIL));
}

event_inherited();
