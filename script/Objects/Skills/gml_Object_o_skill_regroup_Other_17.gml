event_inherited();

if (instance_exists(owner))
    ds_map_replace(data, "Block_Power", math_round(2 * owner.Vitality));
