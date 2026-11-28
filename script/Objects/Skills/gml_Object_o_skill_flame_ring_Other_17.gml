if (instance_exists(owner))
{
    ds_map_replace(data, "Fire_Damage", (14 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Fire_Resistance", math_round((-5 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100));
    ds_map_replace(data, "Chance", (40 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100);
    ds_map_replace(data, "Duration", (3 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100);
}

event_inherited();
