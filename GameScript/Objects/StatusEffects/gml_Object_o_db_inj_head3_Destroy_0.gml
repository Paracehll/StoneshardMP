event_inherited();

with (target)
{
    ds_list_delete(lock_mana_regen, 0);
    ds_list_delete(lock_spells, 0);
}
