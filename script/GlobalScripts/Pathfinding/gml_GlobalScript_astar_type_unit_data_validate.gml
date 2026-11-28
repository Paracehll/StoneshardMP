function astar_type_unit_data_validate(arg0, arg1, arg2)
{
    if (arg1 == 0)
        return arg2;
    
    var _value_change = buffer_peek(arg0, arg1 * global.__astar_type_buffer_step, global.__astar_type_buffer_type);
    
    if (_value_change == 0)
        return arg2;
    
    return _value_change;
}
