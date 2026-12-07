if (instance_exists(owner))
{
    ds_map_replace(data, "Shock_Damage", (math_round(10 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Stagger_Chance", math_round(50 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "Debuff_Chance", math_round(80 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
}

event_inherited();
