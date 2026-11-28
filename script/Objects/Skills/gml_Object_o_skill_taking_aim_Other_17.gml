if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.PRC);
    ds_map_replace(data, "Hit_Chance", 59 + (1 * owner.ranged_skill_learned));
    ds_map_replace(data, "Knockback_Chance", 3 * owner.STR);
    ds_map_replace(data, "Immob_Chance", 3 * owner.AGL);
    ds_map_replace(data, "Stagger_Chance", 3 * owner.PRC);
}

event_inherited();
