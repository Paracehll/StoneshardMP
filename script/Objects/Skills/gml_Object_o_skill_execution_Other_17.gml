if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 1 + (0.05 * owner.STR) + (0.025 * owner.AGL) + (0.025 * owner.PRC));
    ds_map_replace(data, "Regen_MP", owner.WIL * 2.5);
}

event_inherited();
