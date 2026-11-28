function scr_bounty_pouch_get_item()
{
    var _target = argument[0];
    
    if (!instance_exists(_target))
        return -4;
    
    var _item = _target;
    
    if (variable_instance_exists(_item, "children") && instance_exists(_item.children))
        _item = _item.children;
    
    if (!instance_exists(_item))
        return -4;
    
    if (!variable_instance_exists(_item, "data"))
        return -4;
    
    if (!is_numeric(_item.data) || !ds_exists(_item.data, ds_type_map))
        return -4;
    
    return _item;
}
