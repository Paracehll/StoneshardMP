__dsDebuggerMapClear(data);
ds_map_add(data, "ReputationGainGlobal", 5);

switch (stage)
{
    case 1:
        ds_map_add(data, "Pain_Resistance", 5);
        break;
    
    case 2:
        ds_map_add(data, "MP_Restoration", 3);
        ds_map_add(data, "Health_Restoration", 3);
        break;
    
    case 3:
        ds_map_add(data, "Fatigue_Gain", 10);
        break;
    
    case 4:
        ds_map_add(data, "max_mp", 5);
        break;
    
    case 5:
        ds_map_add(data, "Received_XP", 7.5);
        break;
    
    case 6:
        ds_map_add(data, "Stun_Resistance", 5);
        ds_map_add(data, "Knockback_Resistance", 5);
        break;
    
    case 7:
        ds_map_add(data, "max_hp", 5);
        break;
    
    case 8:
        ds_map_add(data, "Crit_Avoid", 5);
        break;
}
