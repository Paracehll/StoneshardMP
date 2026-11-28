if (instance_exists(owner))
{
    ds_map_replace(data, "Chance", scr_petrification_get_chance());
    ds_map_replace(data, "Pure_Damage", math_round(6 * (1 + (owner.Geomantic_Power / 100))));
}

event_inherited();
