event_inherited();

with (target)
{
    ds_list_add(lock_skills, true);
    ds_list_add(lock_spells, true);
}

event_user(0);
