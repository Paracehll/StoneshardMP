var _cursor = argument0;
var _surf = argument1;
var _hx = argument2;
var _hy = argument3;
var _width = surface_get_width(_surf);
var _height = surface_get_height(_surf);
var _size = _width * _height * 4;
var _pixels = global.g_native_cursor_buf;

if (buffer_get_size(_pixels) < _size)
    buffer_resize(_pixels, _size);

buffer_get_surface(_pixels, _surf, 0);
native_cursor_add_from_buffer(_cursor, _pixels, _width, _height, _hx, _hy);
