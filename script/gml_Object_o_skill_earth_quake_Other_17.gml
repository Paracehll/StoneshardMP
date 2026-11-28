if (instance_exists(owner))
{
    ds_map_replace(data, "Mana_Damage", math_round((((3 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) * owner.max_mp) / 100));
    ds_map_replace(data, "Mana_Damage_Max", owner.WIL);
    ds_map_replace(data, "Daze_Chance", (5 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Blunt_Damage", (4 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
}

event_inherited();
