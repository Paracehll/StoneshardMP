if (instance_exists(owner))
{
    ds_map_replace(data, "Shock_Damage", (math_round(3 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Immob_Chance", math_round(7 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
}

event_inherited();
