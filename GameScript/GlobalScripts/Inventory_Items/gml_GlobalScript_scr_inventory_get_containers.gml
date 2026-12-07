function scr_inventory_get_containers(arg0, arg1)
{
    var _array = [];
    var _objectIndex = arg1.object_index;
    
    with (arg0)
    {
        with (itemsContainer)
        {
            for (var _i = 0; _i < guiChildrenCount; _i++)
            {
                with (ds_list_find_value(guiChildrenList, _i))
                {
                    if (contentType != 4769 && scr_item_can_add_to_container(id, arg1))
                        array_push(_array, id);
                }
            }
            
            for (var _i = 0; _i < guiChildrenCount; _i++)
            {
                with (ds_list_find_value(guiChildrenList, _i))
                {
                    if (contentType == 4769)
                        array_push(_array, id);
                }
            }
        }
    }
    
    return _array;
}
