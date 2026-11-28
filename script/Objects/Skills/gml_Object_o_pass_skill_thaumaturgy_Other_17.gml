if (is_open)
{
    ds_map_add(data, "Miracle_Chance", 3);
    ds_map_add(data, "Miracle_Power", 10);
}

if (instance_exists(owner))
    ds_map_replace(text_map, "Magic_Res", -math_round(0.5 * owner.WIL));

event_inherited();
