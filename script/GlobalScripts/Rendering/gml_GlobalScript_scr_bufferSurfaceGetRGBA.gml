function scr_bufferSurfaceGetRGBA(arg0, arg1, arg2, arg3, arg4)
{
    var _rgba = [0, 0, 0, 0];
    
    if (scr_isInBoundsPoint(arg1, arg2, 0, 0, arg3 - 1, arg4 - 1))
    {
        var _offset = (arg1 + (arg3 * arg2)) * 4;
        _rgba[0] = buffer_peek(arg0, _offset, buffer_u8);
        _rgba[1] = buffer_peek(arg0, _offset + 1, buffer_u8);
        _rgba[2] = buffer_peek(arg0, _offset + 2, buffer_u8);
        _rgba[3] = buffer_peek(arg0, _offset + 3, buffer_u8);
    }
    
    return _rgba;
}
