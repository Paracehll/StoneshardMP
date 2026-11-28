function scr_inventory_container_get_size(arg0, arg1)
{
    var _size = [0, 0];
    
    with (arg0)
    {
        with (itemsContainer)
        {
            with (ds_list_find_value_ext(guiChildrenList, arg1, -4))
                _size = [columns, rows];
        }
    }
    
    return _size;
}
