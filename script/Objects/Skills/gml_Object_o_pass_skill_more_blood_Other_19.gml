event_inherited();

if (is_open && scr_two_hands_check())
{
    scr_temp_effect_update(object_index, owner, "Mainhand_Efficiency", 1 + global.open_weapon_one_hand_skills, 3, 2);
    scr_temp_effect_update(object_index, owner, "Offhand_Efficiency", 1 + global.open_weapon_one_hand_skills, 3, 2);
    scr_temp_effect_update(object_index, owner, "Abilities_Energy_Cost", -(1 + global.open_weapon_one_hand_skills), 3, 2);
    scr_skill_category_change_KD(5833, 2);
    scr_skill_category_change_KD(5808, 2, -4, "", "Attack");
}
