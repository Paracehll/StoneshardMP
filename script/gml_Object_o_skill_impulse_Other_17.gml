if (instance_exists(owner))
{
    ds_map_replace(data, "Shock_Damage", (math_round(12 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Knockback_Chance", math_round(40 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "Debuff_Chance", math_round(85 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "Stagger_Chance", math_round(100 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "Debuff_Knockback", math_round(15 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "Debuff_Damage", (math_round(2 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
}

event_inherited();
