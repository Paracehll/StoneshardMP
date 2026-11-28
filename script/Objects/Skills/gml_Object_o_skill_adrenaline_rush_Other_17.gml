if (instance_exists(owner))
{
    ds_map_replace(data, "Restore_MP", 2 * owner.WIL * (1.5 - (owner.HP / owner.max_hp)));
    ds_map_replace(data, "Pain", -2 * owner.WIL * (2 - (owner.HP / owner.max_hp)));
    ds_map_replace(data, "Duration", math_round((owner.Vitality / 2) * (2 - (owner.HP / owner.max_hp))));
}

event_inherited();
