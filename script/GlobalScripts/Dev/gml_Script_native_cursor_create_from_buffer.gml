var _buf = native_cursor_prepare_buffer(41);
var _val_0 = argument[0];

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

buffer_write(_buf, buffer_s32, argument[1]);
buffer_write(_buf, buffer_s32, argument[2]);
buffer_write(_buf, buffer_s32, argument[3]);
buffer_write(_buf, buffer_s32, argument[4]);

if (argument_count >= 6)
{
    buffer_write(_buf, buffer_bool, true);
    buffer_write(_buf, buffer_f64, argument[5]);
}
else
{
    buffer_write(_buf, buffer_bool, false);
}

if (native_cursor_create_from_buffer_raw(buffer_get_address(_buf), 41))
{
    buffer_seek(_buf, buffer_seek_start, 0);
    var _ptr_0 = buffer_read(_buf, buffer_u64);
    var _box_0;
    
    if (_ptr_0 != 0)
        _box_0 = new native_cursor(ptr(_ptr_0));
    else
        _box_0 = undefined;
    
    return _box_0;
}
else
{
    return undefined;
}
