switch (value)
{
    case "Hit":
        stage++;
        anxietyChanceUpdate();
        break;
    
    case "Spell":
        save_counter++;
        anxietyChanceUpdate();
        break;
    
    case "Miscast":
        save_counter = 0;
        ds_map_set(data, "Miscast_Chance", 0);
        break;
    
    default:
        stage = 0;
        ds_map_set(data, "FMB", 0);
        ds_map_set(data, "Hit_Chance", 0);
        break;
}
