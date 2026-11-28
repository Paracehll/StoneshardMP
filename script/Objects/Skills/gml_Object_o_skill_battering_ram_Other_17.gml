if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", math_round(50 + (2.5 * owner.PRC) + (2.5 * owner.AGL)));
    ds_map_replace(data, "Blunt_Damage", math_round((0.5 * owner.Body_DEF) + (0.5 * owner.STR)));
    ds_map_replace(data, "Stagger_Chance", math_round(70 + owner.STR + owner.Vitality));
    ds_map_replace(data, "Stun_Chance", math_round(60 + (2 * owner.STR) + (2 * owner.Vitality)));
    ds_map_replace(data, "Weapon_Damage", max(math_round(0.33 * owner.EVS), 0));
    ds_map_replace(data, "Armor_Piercing", max(math_round(50 + owner.STR), 0));
    ds_map_replace(data, "FMB", max(25 - (1.5 * owner.AGL), 0));
}

event_inherited();
var _body_armor;

if (is_player(owner))
    _body_armor = scr_body_get_weight();
else
    _body_armor = owner.Armor_Type;

if (_body_armor == "Light")
    range++;
else if (_body_armor == "Heavy")
    range--;
