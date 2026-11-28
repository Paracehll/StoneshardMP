var _surf = argument[0];
var _hx = argument[1];
var _hy = argument[2];
var _fps = (argument_count > 3) ? argument[3] : 30;
var _width = surface_get_width(_surf);
var _height = surface_get_height(_surf);
var _size = _width * _height * 4;
var _pixels = global.g_native_cursor_buf;

if (buffer_get_size(_pixels) < _size)
    buffer_resize(_pixels, _size);

buffer_get_surface(_pixels, _surf, 0);
return native_cursor_create_from_buffer(_pixels, _width, _height, _hx, _hy, _fps);
