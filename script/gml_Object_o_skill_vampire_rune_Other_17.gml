if (instance_exists(owner))
{
    ds_map_replace(data, "Unholy_Damage", (9 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Immob_Chance", 26);
}

event_inherited();
