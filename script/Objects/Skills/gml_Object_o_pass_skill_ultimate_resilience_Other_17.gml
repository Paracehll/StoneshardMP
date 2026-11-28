event_inherited();

if (instance_exists(owner))
    ds_map_replace(text_map, "Regen_MP", -5 + owner.WIL);
