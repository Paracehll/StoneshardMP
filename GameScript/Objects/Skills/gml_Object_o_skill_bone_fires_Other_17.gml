if (instance_exists(owner))
{
    ds_map_replace(data, "Piercing_Damage", 12);
    ds_map_replace(data, "Unholy_Damage", 10);
    ds_map_replace(data, "Aoe_Fire_Damage", 5);
    ds_map_replace(data, "Aoe_Unholy_Damage", 5);
    ds_map_replace(data, "Aoe_Sacred_Damage", 5);
    ds_map_replace(data, "Aoe_Arcane_Damage", 5);
}

event_inherited();
