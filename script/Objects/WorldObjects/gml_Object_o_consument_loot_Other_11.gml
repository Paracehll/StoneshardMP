if (variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map))
{
    var _bp_idname = ds_map_find_value_ext(data, "idName", "");
    
    if (_bp_idname == "BountyMoneybag")
    {
        var _bp_ensure = asset_get_index("scr_bounty_pouch_item_ensure");
        
        if (_bp_ensure != -1)
            script_execute(_bp_ensure, id);
        
        var _bp_stack = ds_map_find_value_ext(data, "Stack", 0);
        
        if (_bp_stack > 0)
        {
            if (global.language == 3)
                name += ("（" + string(_bp_stack) + "）");
            else
                name += (" (" + string(_bp_stack) + ")");
            
            ds_map_replace(data, "Name", name);
        }
    }
}

event_inherited();

if (size_can_change)
{
    sprite_index = scr_item_stack_get_sprite(stack);
    scr_loot_mask_update();
    scr_set_hl();
}
