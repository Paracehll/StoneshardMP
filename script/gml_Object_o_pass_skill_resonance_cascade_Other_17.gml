if (instance_exists(owner))
    ds_map_replace(text_map, "Debuff_Chance", math_round(75 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)));

event_inherited();
