if (!is_delete && is_player(owner))
    scr_rest_disable(5376);

event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_attack, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_spells, 0);
    ds_list_delete(lock_items, 0);
}
