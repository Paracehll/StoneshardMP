event_inherited();

if (is_open && attack_result == "crit")
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        scr_temp_effect_update(object_index, target, "Damage_Received", 10, 3, 2);
        scr_temp_effect_update(object_index, owner, "Skills_Energy_Cost", -15, 3, 2);
    }
}
