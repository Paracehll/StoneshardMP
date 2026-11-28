function scr_item_select_get_swap_id(arg0, arg1 = -4)
{
    var _swap = -4;
    
    with (arg0)
    {
        event_user(1);
        var _targetSwap = -4;
        
        if (arg1 == -4)
        {
            _targetSwap = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074, [id], []);
        }
        else
        {
            var _itemsArray = scr_inventory_cells_get_items(arg1, cells_x, cells_y);
            var _itemsArrayLength = array_length(_itemsArray);
            
            if (_itemsArrayLength > 0 && _itemsArrayLength < 2)
                _targetSwap = _itemsArray[0];
        }
        
        if (_targetSwap != -4)
        {
            if (instance_exists(_targetSwap) && scr_backpack_is_empty(id, _targetSwap.owner))
            {
                if (_targetSwap.can_pick || (!instance_exists(o_craftingMenu) && !instance_exists(o_stash_inventory_right)))
                {
                    if (arg1 == -4 || scr_inventory_cells_are_valid(arg1, arg0))
                    {
                        _swap = _targetSwap;
                        highlight_index = 2;
                    }
                }
            }
        }
    }
    
    return _swap;
}
