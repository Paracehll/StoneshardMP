event_inherited();

if (attack_result == "block" || attack_result == "miss" || attack_result == "critBlock")
{
    scr_temp_effect_update(object_index, owner, "Stun_Resistance", 5, 5, 2);
    scr_temp_effect_update(object_index, owner, "Knockback_Resistance", 5, 5, 2);
}
