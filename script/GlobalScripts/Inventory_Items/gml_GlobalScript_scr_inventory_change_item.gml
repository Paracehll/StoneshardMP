function scr_inventory_change_item(arg0, arg1, arg2 = true, arg3 = false)
{
    if (arg1 == undefined)
        arg1 = guiParent;
    
    var _has_owner = ds_map_find_value_ext(data, "HasOwner", -4);
    var _town = ds_map_find_value_ext(data, "Town", "N/A");
    var _stolen_days = ds_map_find_value_ext(data, "Stolen_Days", -4);
    var _stolen_days_stamp = ds_map_find_value_ext(data, "Stolen_Days_Timestamp", -4);
    var _fresh = ds_map_find_value(data, "Fresh");
    
    if (arg2)
        scr_item_destroy(id, false);
    
    with (owner)
    {
        with (scr_inventory_add_item(arg0, id, -4, true, -4, false))
        {
            sh_diss = 200;
            
            if (!__is_undefined(_fresh) && arg3)
                ds_map_replace(data, "Fresh", _fresh);
            
            if (_has_owner != -4)
                scr_item_crime_transfer(_has_owner, _town, _stolen_days, _stolen_days_stamp);
            
            if (scr_inventory_add(other.id))
            {
                scr_item_cells_update(id, false);
                scr_item_attach_to_cell(id, arg1);
            }
            else if (other.object_index == o_inventory || !scr_inventory_add(4748))
            {
                forced_drop = true;
                event_user(15);
            }
            
            scr_item_placed();
            return id;
        }
    }
}

function scr_inventory_change_item_same(arg0)
{
    var _previous_fresh = ds_map_find_value(data, "Fresh");
    var _cell = guiParent;
    scr_item_destroy(id, false);
    
    with (scr_inventory_add_item(arg0, owner))
    {
        sh_diss = 200;
        
        if (!forced_drop && !__is_undefined(_previous_fresh))
            ds_map_replace(data, "Fresh", _previous_fresh);
        
        scr_item_cells_update(id, false);
        scr_item_attach_to_cell(id, _cell);
        scr_item_placed();
        return id;
    }
}

function scr_inventory_change_item_plate(arg0)
{
    var _owner, _cell, _index;
    
    with (arg0)
    {
        _owner = owner;
        _index = food_index;
        _cell = guiParent;
        scr_item_destroy(id, false);
    }
    
    if (scr_inventory_add(_owner))
    {
        sh_diss = 200;
        scr_item_cells_update(id, false);
        scr_item_attach_to_cell(id, _cell);
        i_index = _index;
        ds_map_replace(data, "i_index", i_index);
        scr_consum_food_choose_plate();
        scr_item_placed();
    }
}
