event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("shield")))
{
    scr_temp_effect_update(object_index, target, "Hit_Chance", -10, 5, 2);
    scr_temp_effect_update(object_index, target, "CTA", -15, 5, 2);
    scr_temp_effect_update(object_index, target, "Weapon_Damage", -15, 5, 2);
}
