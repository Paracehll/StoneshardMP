function scr_bufferSurfaceCreate(arg0)
{
    var _buffer = buffer_create(surface_get_width(arg0) * surface_get_height(arg0) * 4, buffer_fast, 1);
    buffer_get_surface(_buffer, arg0, 0);
    return _buffer;
}
