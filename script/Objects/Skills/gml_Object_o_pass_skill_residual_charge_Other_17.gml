event_inherited();

if (instance_exists(owner))
    ds_map_replace(text_map, "Shock_DMG", owner.WIL * 0.2 * ((100 + owner.Electromantic_Power) / 100));
