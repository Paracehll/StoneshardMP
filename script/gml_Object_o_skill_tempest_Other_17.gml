if (instance_exists(owner))
{
    ds_map_replace(data, "Shock_Damage", (math_round(12 * ((100 + owner.Electromantic_Power) / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Stun_Chance", math_round(20 + ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
    ds_map_replace(data, "HP_Limit", 16);
    ds_map_replace(data, "Max_HP_Limit", math_round(20 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));
}

event_inherited();
