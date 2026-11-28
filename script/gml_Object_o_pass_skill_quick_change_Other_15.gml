event_inherited();

if (is_open)
{
    if (damage > 0 && scr_is_weapon_type_any_hand("dagger") && attack_result != "fumble" && attack_result != "fumbleBlock" && attack_result != "miss")
        scr_skill_category_change_KD(5816);
}
