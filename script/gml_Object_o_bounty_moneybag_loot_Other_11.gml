if (variable_instance_exists(id, "data") && is_numeric(data) && ds_exists(data, ds_type_map))
{
    var _idname = ds_map_find_value_ext(data, "idName", "");
    
    if (_idname == "BountyMoneybag")
    {
        var _ensure = asset_get_index("scr_bounty_pouch_item_ensure");
        
        if (_ensure != -1)
            script_execute(_ensure, id);
        
        var _bounty_stack = ds_map_find_value_ext(data, "Stack", 0);
        
        if (_bounty_stack > 0)
        {
            if (global.language == 3)
                name += ("（" + string(_bounty_stack) + "）");
            else
                name += (" (" + string(_bounty_stack) + ")");
            
            ds_map_replace(data, "Name", name);
        }
    }
}

event_inherited();
