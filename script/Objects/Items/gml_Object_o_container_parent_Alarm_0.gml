if (parent != -4)
    instance_activate_object(parent);

if (parent != -4 && instance_exists(parent))
{
    var _list = -4;
    var _stack = 0;
    var _id = id;
    
    with (parent)
    {
        if (object_is(object_index, 4770) || object_is(object_index, 4103))
        {
            _list = ds_map_find_value(data, "lootList");
            
            with (o_inv_slot)
            {
                if (object_index == o_inv_gold)
                {
                    if (owner == _id && !select)
                        _stack += stack;
                }
                else if (object_is_ancestor(object_index, o_inv_bag_parent) || object_is_ancestor(object_index, o_inv_casket_parent))
                {
                    if (owner == _id && !select)
                        _stack += ds_map_find_value(data, "Stack");
                }
            }
            
            ds_map_replace(data, "Stack", _stack);
        }
        else
        {
            _list = loot_list;
        }
        
        can_broke = _id.is_parent_broke;
    }
    
    if (_list)
    {
        scr_save_item(_list, id, false, true);
        
        with (parent)
        {
            if (object_is(object_index, 5034))
                update_ammo_order();
        }
    }
}

instance_destroy();
