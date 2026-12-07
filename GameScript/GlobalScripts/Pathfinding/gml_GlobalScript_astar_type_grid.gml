function astar_type_grid(arg0, arg1)
{
    var _count = arg0 * arg1;
    var _size = _count;
    var _buffer_type = global.__astar_type_buffer_type;
    var _step = global.__astar_type_buffer_step;
    _size = _size * _step;
    var _buffer = buffer_create(_size, buffer_fixed, _step);
    
    for (var i = 0; i < _size; i += _step)
        buffer_poke(_buffer, i, _buffer_type, 1);
    
    var _astar_type_grid = 
    {
        width: arg0,
        height: arg1,
        size: _size,
        buffer: _buffer,
        buffer_pointer: buffer_get_address(_buffer),
        step: _step,
        buffer_type: _buffer_type
    };
    return _astar_type_grid;
}

function __buffer_2d_set(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    buffer_poke(arg0, (arg1 + (arg2 * arg3)) * arg6, arg5, arg4);
}

global.__astar_type_buffer_type = 5;
global.__astar_type_buffer_step = 4;
global.__astar_type_data_max = 32;
