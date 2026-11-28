if (instance_exists(owner))
{
    ds_map_replace(data, "Fire_Damage_Cast", (7 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Fire_Damage_Dot", (4 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Duration", (3 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100);
    ds_map_replace(data, "Chance", 5);
    ds_map_replace(data, "Fire_Resistance", -1);
}

event_inherited();
