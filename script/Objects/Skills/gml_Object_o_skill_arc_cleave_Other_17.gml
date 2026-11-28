if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 10 + owner.PRC);
    ds_map_replace(data, "Bleeding_Chance", 20 + (2 * owner.AGL));
    ds_map_replace(data, "Stagger_Chance", 50 + owner.STR);
    ds_map_replace(data, "Regen_MP", -5 + owner.WIL);
}

event_inherited();
