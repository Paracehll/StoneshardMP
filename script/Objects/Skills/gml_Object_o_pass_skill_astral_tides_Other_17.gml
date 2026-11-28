event_inherited();

if (instance_exists(owner))
    ds_map_replace(text_map, "Arcane_Damage", 5 * (1 + (owner.Arcanistic_Power / 100)));
