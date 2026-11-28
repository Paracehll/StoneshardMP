event_inherited();

with (target)
{
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_spells, 0);
}

with (o_inv_slot)
{
    if (ds_map_find_value(data, "idName") == "Shackles")
    {
        can_remove = true;
        break;
    }
}
