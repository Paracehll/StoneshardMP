var _buf = native_cursor_prepare_buffer(40);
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
var _val_0 = argument1;

if (buffer_exists(_val_0))
{
    buffer_write(_buf, buffer_u64, int64(buffer_get_address(_val_0)));
    buffer_write(_buf, buffer_s32, buffer_get_size(_val_0));
    buffer_write(_buf, buffer_s32, buffer_tell(_val_0));
}
else
{
    buffer_write(_buf, buffer_u64, 0);
    buffer_write(_buf, buffer_s32, 0);
    buffer_write(_buf, buffer_s32, 0);
}

buffer_write(_buf, buffer_s32, argument2);
buffer_write(_buf, buffer_s32, argument3);
buffer_write(_buf, buffer_s32, argument4);
buffer_write(_buf, buffer_s32, argument5);
native_cursor_add_from_buffer_raw(buffer_get_address(_buf), 40);
