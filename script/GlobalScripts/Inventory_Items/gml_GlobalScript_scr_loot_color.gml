function scr_loot_color()
{
    var _id = argument[0];
    var _color = 16777215;
    
    with (_id)
    {
        var _identified = ds_map_find_value(data, "identified");
        _color = ds_map_find_value(data, "Colour");
        
        if (!_identified)
        {
            if (ds_map_find_value(data, "is_cursed"))
            {
                if (ds_map_find_value(data, "cursedQuality") == UnknownEnum.Value_2)
                    _color = make_colour_rgb(89, 219, 76);
                else
                    _color = make_colour_rgb(76, 127, 255);
            }
            else if (object_index == o_inv_bottle || object_index == o_loot_bottle)
            {
                _color = 16777215;
            }
        }
        
        if (__is_undefined(_color))
            _color = 16777215;
    }
    
    return _color;
}

enum UnknownEnum
{
    Value_2 = 2
}
