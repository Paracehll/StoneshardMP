var _buf = native_cursor_prepare_buffer(9);
var _box_0 = argument0;

if (instanceof(_box_0) != "native_cursor")
{
    show_error("Expected a native_cursor, got " + string(_box_0), true);
    exit;
}

var _ptr_0 = _box_0.__ptr__;

if (_ptr_0 == 0)
{
    show_error("This native_cursor is destroyed.", true);
    exit;
}

buffer_write(_buf, buffer_u64, int64(_ptr_0));
native_cursor_add_from_full_path_raw(buffer_get_address(_buf), 9, argument1);
