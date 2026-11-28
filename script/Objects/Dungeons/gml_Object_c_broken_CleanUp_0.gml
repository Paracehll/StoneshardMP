event_inherited();

if (ds_exists(impact_sound, ds_type_list))
    impact_sound = __dsDebuggerListDestroy(impact_sound);

if (ds_exists(emo_sound, ds_type_list))
    emo_sound = __dsDebuggerListDestroy(emo_sound);

if (ds_exists(blood_sound, ds_type_list))
    blood_sound = __dsDebuggerListDestroy(blood_sound);

if (ds_exists(woosh_sound, ds_type_list))
    woosh_sound = __dsDebuggerListDestroy(woosh_sound);
