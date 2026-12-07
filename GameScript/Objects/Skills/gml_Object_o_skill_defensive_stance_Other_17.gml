if (instance_exists(owner))
    ds_map_replace(data, "Block_Recovery", 5 + (0.5 * owner.Vitality));

var _shield = scr_shield_get_weight();
event_inherited();

if (_shield == "Light")
    maxKD = math_round(maxKD * 0.75);
