event_inherited();
is_data_exist = false;

with (target)
{
    if (ds_exists(buffs, ds_type_list))
    {
        var _effect_index = ds_list_find_index(buffs, other.id);
        
        if (_effect_index >= 0)
            ds_list_delete(buffs, _effect_index);
    }
    
    stats_is_change = true;
}
