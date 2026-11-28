function scr_inventory_get_container_by_index(arg0, arg1)
{
    var _container = -4;
    
    with (arg0)
    {
        with (itemsContainer)
            _container = ds_list_find_value_ext(guiChildrenList, arg1, -4);
    }
    
    return _container;
}
