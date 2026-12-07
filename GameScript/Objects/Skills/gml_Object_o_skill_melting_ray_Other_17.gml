if (instance_exists(owner))
{
    ds_map_replace(data, "Fire_Damage_Ray", (6 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Fire_Damage_Explosion", (10 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Chance", (14 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100);
}

event_inherited();
