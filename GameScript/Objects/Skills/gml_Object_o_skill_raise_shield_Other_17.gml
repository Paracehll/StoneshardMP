if (instance_exists(owner))
{
    with (owner)
    {
        ds_map_replace(other.data, "Block_Chance", 10 + ((AGL + Vitality) * scr_shield_get_defence("PRR") * 0.01));
        ds_map_replace(other.data, "Block_Power", math_round(-5 + STR + Vitality));
        ds_map_replace(other.data, "CTA", math_round(5 + (0.5 * AGL)));
        ds_map_replace(other.data, "Block_Restore", math_round(2 * Vitality));
        ds_map_replace(other.data, "Crit_Avoid", math_round(AGL + PRC));
    }
}

event_inherited();
