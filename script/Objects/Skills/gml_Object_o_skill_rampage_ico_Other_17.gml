if (instance_exists(owner))
    ds_map_replace(data, "Max_HP_Limit", math_round(20 + (owner.STR * 0.5)));

event_inherited();
