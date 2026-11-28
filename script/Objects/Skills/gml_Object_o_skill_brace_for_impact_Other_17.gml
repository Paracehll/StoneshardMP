if (instance_exists(owner))
{
    ds_map_replace(data, "CRT", -100);
    ds_map_replace(data, "AP", -(5 + (2 * owner.Vitality)));
    ds_map_replace(data, "Hit_Chance", -(5 + (0.5 * owner.PRC)));
    ds_map_replace(data, "FMB", 1.5 * owner.AGL);
    ds_map_replace(data, "Bodypart_Damage", -25);
}

var _body_armor;

if (is_player(owner))
    _body_armor = scr_body_get_weight();
else
    _body_armor = owner.Armor_Type;

event_inherited();

if (_body_armor == "Heavy")
    maxKD = math_round(maxKD * 0.67);
