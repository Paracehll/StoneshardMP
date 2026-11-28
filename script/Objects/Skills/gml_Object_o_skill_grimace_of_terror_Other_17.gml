if (instance_exists(owner))
    ds_map_replace(data, "Psionic_Damage", (9 * owner.Magic_Power) / 100);

event_inherited();
