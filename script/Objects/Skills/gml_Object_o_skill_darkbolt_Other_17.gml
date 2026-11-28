if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", 75 + (1.5 * owner.PRC));
    ds_map_replace(data, "Unholy_Damage", (9 * owner.Magic_Power) / 100);
}

event_inherited();
