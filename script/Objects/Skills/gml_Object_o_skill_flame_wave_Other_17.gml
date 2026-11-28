if (instance_exists(owner))
    ds_map_replace(data, "Fire_Damage", (15 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);

event_inherited();
