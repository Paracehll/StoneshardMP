function scr_save_damage_received(arg0, arg1, arg2 = true)
{
    if (!instance_exists(arg0))
        return false;
    
    if (object_is_ancestor(object_index, o_unit))
    {
        var _key = string(arg0.id);
        var _value = ds_map_find_value(Received_Damage_Priority, _key);
        last_damage_taken = arg1;
        
        if (!__is_undefined(_value))
        {
            if (arg2)
                arg1 += _value;
            else
                arg1 = _value;
        }
        
        ds_map_replace(Received_Damage_Priority, _key, arg1);
    }
}
