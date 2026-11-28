with (target)
{
    if (ds_exists(buffs, ds_type_list))
        ds_list_delete(buffs, ds_list_find_index(buffs, other.id));
    
    stats_is_change = true;
}
