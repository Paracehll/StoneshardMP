if (instance_exists(owner))
{
    ds_map_replace(data, "Immob_Chance", 70 + owner.WIL);
    ds_map_replace(data, "Unholy_Damage", (9 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Frost_Damage", (9 * owner.Magic_Power) / 100);
}

event_inherited();
