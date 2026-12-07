function scr_inventory_cell_get_owner(arg0 = id)
{
    var _owner = -4;
    
    with (arg0)
        _owner = owner;
    
    return _owner;
}
