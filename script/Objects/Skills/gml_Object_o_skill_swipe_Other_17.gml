if (instance_exists(owner))
    ds_map_replace(data, "Knockback_Chance", 80 + (2 * owner.STR));

event_inherited();
