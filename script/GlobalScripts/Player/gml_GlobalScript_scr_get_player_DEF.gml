function scr_get_player_DEF()
{
    var _def = 0;
    
    with (o_armor_slot_parent)
    {
        with (children)
        {
            var _value = ds_map_find_value(data, "DEF");
            
            if (!__is_undefined(_value))
                _def += _value;
        }
    }
    
    return _def;
}
