if (instance_exists(owner))
    ds_map_replace(data, "DMG", (math_round(10 + (1.5 * owner.WIL)) * owner.Magic_Power) / 100);

event_inherited();
