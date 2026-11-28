event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Physical_Resistance", 20);
    ds_map_add(other.data, "Damage_Received", -10);
    var bleeding_array = scr_instance_in_list(6043, buffs, 1);
    
    if (is_array(bleeding_array))
    {
        for (var i = 0; i < array_length(bleeding_array); i++)
            instance_destroy(bleeding_array[i]);
    }
}
