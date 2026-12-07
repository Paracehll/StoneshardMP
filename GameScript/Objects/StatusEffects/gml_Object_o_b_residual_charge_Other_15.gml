event_inherited();

if (instance_exists(owner))
    ds_map_replace(data, "Shock_Damage", owner.WIL * 0.2 * ((100 + owner.Electromantic_Power) / 100));
