function scr_item_stack_build(arg0 = false, arg1 = owner)
{
    if (size_can_change)
        scr_item_stack_choose_sprite(arg0, arg1);
    
    if (!forced_drop)
        scr_item_stack_get_index();
}

function scr_item_stack_choose_sprite(arg0 = false, arg1 = owner, arg2 = true)
{
    var _container = arg1;
    
    if (instance_exists(arg1))
        _container = arg1.object_index;
    
    if (select)
        arg2 = false;
    
    s_index = scr_item_stack_get_sprite(stack, object_index, _container);
    
    if (s_prev_index != s_index)
    {
        if (arg2)
            scr_item_cells_update(id, false);
        
        if (arg0 && !equipped && !is_deactivated)
        {
            if (!slotDestroyed)
            {
                if (!scr_inventory_add(arg1, id))
                {
                    forced_drop = true;
                    event_user(15);
                }
            }
        }
        else
        {
            event_user(1);
            
            if (arg2 && !equipped)
                scr_item_cells_update(id, true);
        }
        
        draw_stack_shift = sprite_get_height(s_index) - 11;
        s_prev_index = s_index;
    }
}

function scr_item_stack_get_sprite(arg0 = stack, arg1 = object_index, arg2 = object_index)
{
    var _sprite = object_get_sprite(arg1);
    
    if (arg1 == 6445 || arg1 == 5173)
    {
        var _base = (arg1 == 6445) ? "s_inv_fodder" : "s_loot_fodder";
        
        if (arg0 <= 100)
            return __asset_get_index(_base + "01");
        
        if (arg0 <= 250)
            return __asset_get_index(_base + "02");
        
        if (arg0 <= 499)
            return __asset_get_index(_base + "03");
        
        return __asset_get_index(_base + "04");
    }
    else
    {
        var _spr_name = sprite_get_name(_sprite);
        
        if (arg0 > 3)
            _sprite = sprite_get_index(string_replace_all(_spr_name, "01", "02"), _sprite);
    }
    
    return _sprite;
}

function scr_item_stack_get_index()
{
    if (object_is(object_index, 197))
    {
        if (stack < 6)
            i_index = stack - 1;
        else if (stack < 51)
            i_index = 5;
        else
            i_index = 6;
    }
    else if (object_is(object_index, 3192))
    {
        if (stack <= 3)
            i_index = stack - 1;
        else if (stack <= 9)
            i_index = stack - 4;
        else
            i_index = 6;
    }
    else if (stack <= 5)
    {
        i_index = stack - 1;
    }
    else
    {
        i_index = 5;
    }
    
    ds_map_replace(data, "i_index", i_index);
}
