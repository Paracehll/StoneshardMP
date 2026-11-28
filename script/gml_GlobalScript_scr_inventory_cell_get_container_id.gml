function scr_inventory_cell_get_container_id(arg0 = id)
{
    var _id = -4;
    
    with (arg0)
        _id = guiParent;
    
    return _id;
}
