event_inherited();
__dsDebuggerMapClear(data);
ds_map_add(data, "Hunger_Resistance", 100);
ds_map_add(data, "Healing_Received", 25);
ds_map_add(data, "EVS", -5);
ds_map_add(data, "Fatigue_Gain", 10);
ds_map_add(data, "Morale_Change", 0.01);

if (stage >= 2)
{
    ds_map_add(data, "Received_XP", 5);
    ds_map_add(data, "EVS", -5);
    ds_map_add(data, "Sanity_Change", 0.01);
}
