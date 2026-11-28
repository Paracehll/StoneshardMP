event_inherited();
loot_list = __dsDebuggerListDestroy(loot_list);

if (can_broke)
{
    if (variable_instance_exists(id, "impact_sound"))
        impact_sound = __dsDebuggerListDestroy(impact_sound);
    
    if (variable_instance_exists(id, "emo_sound"))
        emo_sound = __dsDebuggerListDestroy(emo_sound);
    
    if (variable_instance_exists(id, "blood_sound"))
        blood_sound = __dsDebuggerListDestroy(blood_sound);
    
    if (variable_instance_exists(id, "woosh_sound"))
        woosh_sound = __dsDebuggerListDestroy(woosh_sound);
}
