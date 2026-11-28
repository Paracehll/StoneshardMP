if (is_open)
{
    var fire_id = scr_instance_exists_in_list(5912, target.buffs);
    
    if (fire_id)
    {
        with (fire_id)
            scr_modifer_duration_change(1);
        
        scr_temp_effect_update(object_index, target, "Fire_Resistance", -5, 3, 3);
    }
}

target = -4;
