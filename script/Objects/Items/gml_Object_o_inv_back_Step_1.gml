if (!variable_instance_exists(id, "ebsBlk"))
    ebsBlk = false;

var _wrong = false;

if (variable_global_exists("extra_back_slot_id") && global.extra_back_slot_id != -4 && (slot == "Back" || slot == "BackBlk"))
{
    var _dragged = -4;
    
    with (o_inv_slot)
    {
        if (select && slot == "Back")
            _dragged = id;
    }
    
    if (_dragged == -4)
    {
        with (o_inv_backpack_parent)
        {
            if (select)
                _dragged = id;
        }
    }
    
    if (_dragged == -4)
    {
        with (o_inv_slot)
        {
            if (inmouse && object_index == o_inv_slot && !equipped && slot == "Back")
                _dragged = id;
        }
    }
    
    if (_dragged == -4)
    {
        with (o_inv_backpack_parent)
        {
            if (inmouse && !equipped)
                _dragged = id;
        }
    }
    
    if (_dragged != -4)
    {
        var _isExtra = id == global.extra_back_slot_id;
        var _bag = object_is_ancestor(_dragged.object_index, o_inv_backpack_parent) || (variable_instance_exists(_dragged.id, "IsContainer") && _dragged.IsContainer == true) || (variable_instance_exists(_dragged.id, "cells_x_size") && _dragged.cells_x_size > 0);
        
        if ((_isExtra && !_bag) || (!_isExtra && _bag))
            _wrong = true;
    }
}

if (_wrong)
{
    slot = "BackBlk";
    ebsBlk = true;
}
else if (ebsBlk)
{
    slot = "Back";
    ebsBlk = false;
}
