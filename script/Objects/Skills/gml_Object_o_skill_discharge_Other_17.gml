if (instance_exists(owner))
{
    ds_map_replace(data, "Shock_Damage", (math_round(8 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Hit_Chance", owner.Spell_Hit_Chance + 10);
    ds_map_replace(data, "Debuff_Chance", math_round(70 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "Knockback_Chance", math_round(35 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
}

event_inherited();
