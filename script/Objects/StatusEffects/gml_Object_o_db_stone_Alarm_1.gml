with (target)
{
    ds_list_add(lock_turn, true);
    ds_list_add(lock_attack, true);
    ds_list_add(lock_skills, true);
    ds_list_add(lock_spells, true);
    ds_list_add(lock_items, true);
}

event_inherited();
scr_effect_replace();
