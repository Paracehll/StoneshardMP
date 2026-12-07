var _buf = native_cursor_prepare_buffer(8);

if (native_cursor_create_from_full_path_raw(buffer_get_address(_buf), 8, argument0))
{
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
