function scr_inventory_add(arg0, arg1 = id, arg2 = -4)
{
    var _placed = false;
    
    with (arg1)
    {
        var _equippedID = equipped_id;
        equipped = false;
        equipped_id = -4;
        event_user(1);
        
        if (!select)
            scr_item_cells_update(id, false);
        
        var _cell = scr_inventory_get_cell_free(arg0, arg1, arg2);
        
        if (_cell != -4)
        {
            owner = arg0.id;
            scr_guiVisibleUpdate(id, true);
            scr_guiLayoutOffsetUpdate(id, 0, 0);
            scr_guiPositionOffsetUpdate(id, 0, 0);
            scr_item_attach_to_cell(id, _cell);
            hoverID = scr_hoverDestroy(hoverID, false);
            hoverComparisonID = scr_hoverDestroy(hoverComparisonID, false);
            _placed = true;
        }
        
        if (_placed)
        {
            equipped_highlight_alpha = 0;
        }
        else
        {
            equipped_id = _equippedID;
            equipped = equipped_id != -4;
            event_user(1);
            
            if (!select)
                scr_item_cells_update(id, true);
        }
    }
    
    return _placed;
}
