function astar_type_unit_data()
{
    var _buffer_type = global.__astar_type_buffer_type;
    var _step = global.__astar_type_buffer_step;
    var _data_max = global.__astar_type_data_max;
    var _size = _data_max * _step;
    var _buffer = buffer_create(_size, buffer_fixed, _step);
    
    for (var i = 0; i < _size; i += _step)
        buffer_poke(_buffer, i, _buffer_type, 0);
    
    return _buffer;
}
