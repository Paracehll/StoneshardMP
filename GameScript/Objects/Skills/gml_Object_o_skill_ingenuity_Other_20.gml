event_inherited();

with (o_inv_slot)
{
    if (owner.object_index != o_trade_inventory && object_index == o_inv_slot)
    {
        var _dur_is_upgrade = true;
        var _max_dur = ds_map_find_value(data, "MaxDuration");
        
        if (scr_weapon_array_get_simple("MaxDuration") == _max_dur && (type == "shield" || type == "Head" || type == "Chest" || type == "Arms" || type == "Waist" || type == "Legs"))
            _dur_is_upgrade = false;
        
        if (!ds_map_find_value(data, "identified") || _dur_is_upgrade)
            image_alpha = 0.25;
        else
            image_alpha = 1;
    }
    else
    {
        image_alpha = 0.25;
    }
    
    can_pick = false;
}
