global.ptr_t_native_cursor = ["native_cursor"];
global.g_native_cursor_buf = buffer_create(16, buffer_grow, 1);
global.g_native_cursor_dir = filename_dir(parameter_string(0));
var i = 0;
global.g_native_cursor_dirs = array_create(0);
global.g_native_cursor_dirs[i++] = global.g_native_cursor_dir;
global.g_native_cursor_dirs[i++] = working_directory;
global.g_native_cursor_dirs[i++] = game_save_id;
global.g_native_cursor_dirn = i;

while (--i >= 0)
{
    var s = global.g_native_cursor_dirs[i];
    
    switch (string_ord_at(s, string_length(s)))
    {
        case 47:
        case 92:
            break;
        
        default:
            global.g_native_cursor_dirs[i] = s + "/";
    }
}

var _info = os_get_info();
var _swap_br = !ds_map_exists(_info, "video_adapter_0_name");
__dsDebuggerMapDestroy(_info);
native_cursor_preinit_raw(window_handle(), _swap_br);
