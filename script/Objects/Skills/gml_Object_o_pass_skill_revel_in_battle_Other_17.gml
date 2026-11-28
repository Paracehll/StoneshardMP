event_inherited();

if (instance_exists(owner))
    ds_map_replace(text_map, "Regen_MP", math_round(10 + owner.WIL));
