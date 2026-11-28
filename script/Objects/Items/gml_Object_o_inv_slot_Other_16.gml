if (instance_exists(o_player) && equipped && is_numeric(data) && ds_exists(data, ds_type_map) && object_index == o_inv_slot)
{
    idName = ds_map_find_value(data, "idName");
    
    if (ds_map_find_value(data, "is_cursed"))
        scr_psy_change("SanitySituational", -0.005, "cursed_item");
    
    if (idName == "Rusted Shackles")
    {
        with (o_player)
        {
            if (!scr_instance_exists_in_list(5923))
                scr_effect_create(5923, 100);
        }
    }
    else if (idName == "Witch Hat")
    {
        name = ds_map_find_value(data, "Name");
        scr_random_speech("hat_line", 1, 5376, false, 9220290, 0, id);
    }
    else if (idName == "Shackles")
    {
        with (o_player)
        {
            if (!scr_instance_exists_in_list(2866))
                scr_effect_create(2866, 1);
        }
    }
    else if (idName == "Heater Shield B" && !scr_dialogue_complete("Heater Shield B"))
    {
        var _instance = instance_nearest(o_player.x, o_player.y, o_npc_guard_brynn);
        
        if (_instance && scr_tile_distance(5376, _instance) <= 2)
        {
            with (_instance)
            {
                scr_dialogue_start("brynn_council_shield");
                scr_dialogue_complete("Heater Shield B", 1);
                break;
            }
        }
    }
}

if (instance_exists(o_perk_artifact_knowledge) && !identified && scr_chance_value(1))
{
    ds_map_set(data, "identified", true);
    identified = true;
    sh_diss = 200;
    
    if (inmouse)
    {
        scr_guiInteractiveEventPerform(id, 1);
        scr_guiInteractiveEventPerform(id, 0);
    }
}

if (!slotDestroyed && (object_index == o_inv_slot || durability_change))
{
    var _size = ds_map_size(data);
    var _key = ds_map_find_first(data);
    
    for (var i = 0; i < _size; i++)
    {
        if (!ds_map_find_value_ext(global.attribute_negative, _key, false))
        {
            if (!__is_undefined(ds_map_find_value(global.attribute, _key)))
            {
                var _value = scr_real_lite(ds_map_find_value(data, _key));
                
                if (_value > 0)
                    ds_map_replace(crash_value_map, _key, _value - (_value * DurDecrease));
            }
        }
        
        _key = ds_map_find_next(data, _key);
    }
}
