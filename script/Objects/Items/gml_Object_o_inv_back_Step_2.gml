event_inherited();

if (!global.inv_select && variable_global_exists("extra_back_slot_id") && global.extra_back_slot_id != -4 && (slot == "Back" || slot == "BackBlk"))
{
    var _item = -4;
    
    with (o_inv_slot)
    {
        if (inmouse && object_index == o_inv_slot && !equipped && slot == "Back")
            _item = id;
    }
    
    if (_item == -4)
    {
        with (o_inv_backpack_parent)
        {
            if (inmouse && !equipped)
                _item = id;
        }
    }
    
    if (_item != -4)
    {
        var _isExtra = id == global.extra_back_slot_id;
        var _bag = object_is_ancestor(_item.object_index, o_inv_backpack_parent) || (variable_instance_exists(_item.id, "IsContainer") && _item.IsContainer == true) || (variable_instance_exists(_item.id, "cells_x_size") && _item.cells_x_size > 0);
        
        if ((_isExtra && !_bag) || (!_isExtra && _bag))
        {
            if (variable_instance_exists(id, "subframe_alpha"))
                subframe_alpha = 0;
            
            if (variable_instance_exists(id, "subframe_index"))
                subframe_index = 0;
            
            if (variable_instance_exists(id, "equipped_highlight_alpha"))
                equipped_highlight_alpha = 0;
            
            if (children != -4 && instance_exists(children) && variable_instance_exists(children, "equipped_highlight_alpha"))
                children.equipped_highlight_alpha = 0;
        }
    }
}
