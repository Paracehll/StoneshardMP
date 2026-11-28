if (instance_exists(owner))
{
    ds_map_replace(data, "Fire_Damage", (10 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Chance", (20 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100);
}

event_inherited();
