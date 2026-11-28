if (instance_exists(animation))
    other.animation.is_loop = false;

event_inherited();
scr_escapeButtonListRemove();

with (o_player)
{
    ds_list_delete(lock_attack, false);
    ds_list_delete(lock_skills, false);
    ds_list_delete(lock_spells, false);
    ds_list_delete(lock_turn, false);
}
