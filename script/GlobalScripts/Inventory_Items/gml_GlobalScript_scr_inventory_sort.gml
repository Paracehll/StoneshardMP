function scr_inventory_sort(arg0)
{
    var _bufferContainer = scr_guiCreateContainer(-4, 85);
    var _array = [];
    
    with (o_inv_slot)
    {
        if (owner == arg0 && !is_deactivated && !equipped)
        {
            event_user(1);
            scr_item_cells_update(id, false);
            scr_guiContainerChildAdd(_bufferContainer, id);
            array_push(_array, id);
        }
    }
    
    scr_guiContainerUpdate(_bufferContainer);
    
    if (array_length(_array) > 0)
    {
        var _itemsArray = scr_items_sort(_array);
        var _itemsArrayLength = array_length(_itemsArray);
        
        for (var _i = 0; _i < _itemsArrayLength; _i++)
        {
            var _instancesArray = _itemsArray[_i][2];
            var _instancesArrayLength = array_length(_instancesArray);
            
            for (var _j = 0; _j < _instancesArrayLength; _j++)
            {
                with (_instancesArray[_j])
                {
                    __show_debug_message(string(_i) + ": " + string(scr_loot_name(id)));
                    
                    if (!scr_inventory_add(arg0))
                    {
                        forced_drop = true;
                        event_user(15);
                    }
                }
            }
        }
    }
    
    instance_destroy(_bufferContainer);
}
