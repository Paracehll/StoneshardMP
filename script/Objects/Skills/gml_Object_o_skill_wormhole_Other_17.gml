event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Arcane_Damage", (10 * (1 + (owner.Arcanistic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Arcane_Damage_Add", (12 * (1 + (owner.Arcanistic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Duration", 3);
    ds_map_replace(data, "Stun_Chance", 60 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100));
}

if (save_counter)
    MPcost = 0;
