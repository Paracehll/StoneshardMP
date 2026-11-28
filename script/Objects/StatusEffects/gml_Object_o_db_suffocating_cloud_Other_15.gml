event_inherited();

with (target)
{
    if (size == "giant")
        ds_map_replace(other.data, "VSN_Bonus", -0.25);
    else
        ds_map_replace(other.data, "VSN", -VSN + 1);
    
    ds_map_replace(other.data, "Hit_Chance", -20);
    ds_map_replace(other.data, "FMB", 20);
    
    if (scr_chance_value(33))
    {
        var _cough = scr_instance_exists_in_list(5951);
        
        if (!_cough)
            scr_effect_create(5951, 1, id, id);
    }
}
