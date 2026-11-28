event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "PRR", -100);
    ds_map_add(other.data, "CTA", -100);
    ds_map_add(other.data, "EVS", -100);
    ds_map_add(other.data, "Pain_Resistance", 100);
    ds_map_add(other.data, "Psionic_Resistance", 100);
    ds_map_add(other.data, "Healing_Received", -75);
    
    if (is_player())
    {
        with (o_container_parent)
            event_user(13);
    }
}
