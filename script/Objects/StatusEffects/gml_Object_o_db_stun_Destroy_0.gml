event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_attack, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_items, 0);
    ds_list_delete(lock_spells, 0);
    scr_enemy_toggle_flight(true);
    Stun_Immunity = is_player() ? false : scr_GetMobParametr("Control_Immunity");
}

effect_id = scr_onUnitEffectDestroy(effect_id);
