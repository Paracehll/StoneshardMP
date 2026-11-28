if (instance_exists(owner))
{
    ds_map_replace(data, "HP", math_round(owner.Vitality));
    ds_map_replace(data, "Condition", math_round((0.5 * owner.Vitality) + (0.5 * owner.PRC)));
    ds_map_replace(data, "Healing_Received", math_round(30 + (3 * owner.PRC)));
    ds_map_replace(data, "Health_Restoration", math_round(5 + (0.5 * owner.AGL)));
    ds_map_replace(data, "Duration", math_round(6 * owner.WIL));
}

event_inherited();
