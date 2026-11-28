if (instance_exists(owner))
{
    ds_map_replace(data, "Shock_Damage", (math_round(4 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Knockback_Chance", math_round(14 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
}

event_inherited();
