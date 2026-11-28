event_inherited();

if (is_full_destroy)
{
    with (corpse)
    {
        image_speed = 1;
        is_delete = false;
        delete_collision = false;
        
        with (o_controller)
            scr_collision_add(newgrid, other.x div 26, other.y div 26);
    }
    
    with (o_inv_slot)
    {
        if (object_index == o_inv_slot)
        {
            if (ds_map_find_value(data, "quality") != UnknownEnum.Value_6)
                scr_rerrol_item_simple(UnknownEnum.Value_1);
            
            var dur = ds_map_find_value_ext(data, "Duration", -4);
            var max_dur = ds_map_find_value_ext(data, "MaxDuration", -4);
            ds_map_replace(data, "Duration", max(1, dur - (max_dur * random_range(0.05, 0.24))));
        }
    }
    
    scr_delete_npc("any");
    scr_effect_create(5929, 3000);
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_6 = 6
}
