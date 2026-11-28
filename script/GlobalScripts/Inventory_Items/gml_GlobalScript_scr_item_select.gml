function scr_item_select(arg0)
{
    var _itemID = id;
    
    if (arg0)
    {
        if (!select)
        {
            depth = -12900;
            select = true;
            select_cell_id = -4;
            global.inv_select = true;
            
            if (can_pick && !instance_is_array(owner, [4749, 1970]))
                scr_escapeButtonListAdd(id);
            
            with (o_floor_target)
                draw_cursor = false;
            
            with (o_shine)
            {
                if (owner == _itemID)
                    instance_destroy();
            }
            
            if (select_highlight_id != -4)
            {
                instance_destroy(select_highlight_id);
                select_highlight_id = -4;
            }
            
            select_highlight_id = instance_create_depth(-50, -50, 0, o_inv_select_highlight);
            
            with (select_highlight_id)
                owner = _itemID;
            
            scr_item_cells_update(id, false);
        }
    }
    else if (select)
    {
        select = false;
        select_cell_id = -4;
        global.inv_select = false;
        scr_escapeButtonListRemove(id);
        
        with (o_floor_target)
            draw_cursor = true;
        
        if (select_highlight_id != -4)
        {
            instance_destroy(select_highlight_id);
            select_highlight_id = -4;
        }
    }
}
