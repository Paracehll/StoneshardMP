function astar_type_set(arg0, arg1, arg2, arg3)
{
    with (arg0)
    {
        if (arg1 < 0 || arg2 < 0 || arg1 >= width || arg2 >= height)
            break;
        
        var _offset = (arg1 + (arg2 * width)) * step;
        buffer_poke(buffer, _offset, buffer_type, arg3);
    }
}
