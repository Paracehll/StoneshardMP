var _path = argument0;
var n = global.g_native_cursor_dirn;

for (var i = 0; i < n; i++)
{
    var _cp = global.g_native_cursor_dirs[i] + _path;
    
    if (native_cursor_check_full_path(_cp))
        return _cp;
}

return _path;
