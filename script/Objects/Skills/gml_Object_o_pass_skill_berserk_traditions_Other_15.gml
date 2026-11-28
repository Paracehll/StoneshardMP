event_inherited();

if (is_enemy_skill || scr_two_hands_check())
{
    if (attack_result == "miss" || attack_result == "fumble" || attack_result == "fumbleBlock")
        scr_temp_effect_update(object_index, owner, "CRT", 4, 10, 5, false);
}
