function ctr_dev_info_modes(arg0) constructor
{
    static mode_add = function(arg0, arg1)
    {
        var _mode = 
        {
            name: arg0,
            draw: method(owner, arg1)
        };
        array_push(modes, _mode);
        mode_count++;
        return self;
    };
    
    static mode_switch = function(arg0 = 1)
    {
        mode_index = (mode_index + arg0) - (mode_count * floor((mode_index + arg0) / mode_count));
        global.dev_info_mode_index = mode_index;
    };
    
    static mode_draw = function()
    {
        var _mode = modes[mode_index];
        
        if (_mode)
        {
            draw_text(camera_get_view_x(view_camera[view_current]) + 32, camera_get_view_y(view_camera[view_current]) + 32, _mode.name);
            _mode.draw();
        }
    };
    
    static mode_get_name = function()
    {
        var _mode = modes[mode_index];
        var _name = (_mode == -4) ? "Unknow" : _mode.name;
        return _name;
    };
    
    owner = arg0;
    modes = [-4];
    mode_count = 1;
    mode_index = global.dev_info_mode_index;
}
