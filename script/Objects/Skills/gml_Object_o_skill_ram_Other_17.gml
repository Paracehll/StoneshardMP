if (instance_exists(owner))
{
    ds_map_replace(data, "Blunt_Damage", (8 + (0.3 * owner.Block_PowerMax)) * scr_surprice_on_rush());
    ds_map_replace(data, "Daze_Chance", (2 * owner.AGL) + (2 * owner.PRC));
    ds_map_replace(data, "Knockback_Chance", 60 + (2 * owner.STR));
    ds_map_replace(data, "CRT", 0.2 * owner.PRR * scr_surprice_on_rush());
    ds_map_replace(data, "Hit_Chance", 80 + (2 * owner.PRC));
    ds_map_replace(data, "Block_Restore", -5 + (2 * owner.Vitality));
}

var _shield = scr_shield_get_weight();
event_inherited();

if (_shield == "Light")
    maxKD = math_round(maxKD * 0.75);
