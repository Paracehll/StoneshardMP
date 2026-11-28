event_inherited();

if (attack_result != "miss")
{
    var _repeats = (!is_enemy_skill && scr_shield_get_weight() == "Light") ? 2 : 1;
    
    repeat (_repeats)
        scr_temp_effect_update(object_index, owner, "MP_Restoration", 3, 6, 5);
}
