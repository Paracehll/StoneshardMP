function scr_inventory_cell_get_type(arg0 = id)
{
    var _type = -4;
    
    with (arg0)
        _type = guiParent.contentType;
    
    return _type;
}
