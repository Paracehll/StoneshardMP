event_inherited();
var _is_dish = object_is_ancestor(parent.object_index, o_inv_dish_with_plates);
var _is_bottle_for_water = object_is_ancestor(parent.object_index, o_inv_bottle_water);
var _is_milk = parent.object_index == o_inv_pot_milk || parent.object_index == o_inv_milk;
var _is_candle = object_is_ancestor(parent.object_index, o_inv_candle_parent);
is_candle = _is_candle;
is_dish_plate = _is_dish;
is_milk = _is_milk;
is_bottle_for_water = _is_bottle_for_water;

with (o_inv_slot)
{
    var _success = false;
    
    if (owner.object_index == o_trade_inventory || id == other.parent || is_open)
    {
        _success = false;
    }
    else if (_is_candle)
    {
        if (object_index != o_inv_torch && object_index != o_inv_lantern_axonian && object_is_ancestor(object_index, o_inv_torches) && charge < max_charge)
            _success = true;
    }
    else if (object_index == other.parent.object_index || (object_is_ancestor(object_index, o_inv_bag_parent) && object_is_ancestor(other.parent.object_index, o_inv_bag_parent)))
    {
        if (object_is_ancestor(object_index, o_inv_bag_parent))
        {
            if (ds_map_find_value(data, "Stack") < stack_limit)
                _success = true;
        }
        else if (duration)
        {
            _success = ds_map_find_value(data, "Duration") < ds_map_find_value(data, "MaxDuration");
        }
        else if (charge < max_charge)
        {
            _success = true;
        }
    }
    else if (_is_milk)
    {
        if (object_index == o_inv_pot || object_index == o_inv_clay_jug || object_index == o_inv_pot_milk)
            _success = true;
    }
    else if (_is_dish && is_plate)
    {
        _success = true;
        
        if (object_index == o_inv_wooden_plate)
        {
            var _id_name = other.parent.idName;
            _id_name = string_replace(_id_name, "_rot", "");
            var _data = ds_map_find_value(global.recipes_food_data, _id_name);
            
            if (!__is_undefined(_data))
            {
                if (ds_map_find_value(_data, "PLATE") == "X")
                    _success = false;
            }
        }
    }
    else if (_is_bottle_for_water && ((object_is_ancestor(object_index, o_inv_bottle_water) && charge < max_charge) || object_is_ancestor(object_index, o_inv_dishes)))
    {
        _success = true;
    }
    
    image_alpha = _success ? 1 : 0.25;
    can_pick = false;
}
