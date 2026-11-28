if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", -(30 - owner.AGL));
    ds_map_replace(data, "Energy_Steal", 15 + (2 * owner.WIL));
    ds_map_replace(data, "Daze_Chance", 40 + owner.STR + owner.PRC);
    ds_map_replace(data, "Knockback_Chance", 40 + owner.STR + owner.AGL);
    ds_map_replace(data, "Stagger_Chance", 40 + (2 * owner.STR));
}

event_inherited();
