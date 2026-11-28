event_inherited();

with (o_player)
{
    ds_list_add(lock_attack, true);
    ds_list_add(lock_skills, true);
    ds_list_add(lock_spells, true);
    ds_list_add(lock_turn, true);
}

scr_escapeButtonListAdd(id, 6);
alarm[5] = 10;
