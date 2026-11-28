if (instance_exists(owner))
{
    ds_map_replace(data, "Blunt_Damage", (6 + (0.25 * owner.Block_PowerMax)) * scr_surprice_on_rush());
    ds_map_replace(data, "Knockback_Chance", 40 + owner.STR + owner.AGL);
    ds_map_replace(data, "Stagger_Chance", 60 + (2 * owner.STR));
    ds_map_replace(data, "Hit_Chance", 65 + (2 * owner.PRC));
    ds_map_replace(data, "CRT", 0.1 * owner.PRR * scr_surprice_on_rush());
    ds_map_replace(data, "Block_Recovery", 0.5 * owner.Vitality);
}

var _shield = scr_shield_get_weight();
event_inherited();

if (_shield == "Light")
    maxKD = math_round(maxKD * 0.75);
