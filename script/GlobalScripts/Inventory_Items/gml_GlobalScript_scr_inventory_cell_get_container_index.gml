function scr_inventory_cell_get_container_index(arg0 = id)
{
    var _index = -4;
    
    with (arg0)
    {
        with (guiParent)
            _index = index;
    }
    
    return _index;
}
