function ctr_noise_debug() constructor
{
    static source_add = function(arg0, arg1, arg2, arg3, arg4 = false)
    {
        var _r = math_round(arg2 + 1);
        var _vb = vertex_create_buffer();
        vertex_begin(_vb, global.__noise_debug_format);
        var i = -_r;
        
        while (i <= _r)
        {
            var j = -_r;
            
            while (j <= _r)
            {
                var _check_x = arg0 + i;
                var _check_y = arg1 + j;
                var _is_hearing = scr_noise_is_hear(arg0, arg1, _check_x, _check_y, arg2, 3);
                var _col = _is_hearing ? 65280 : 255;
                cell_add(_vb, _check_x, _check_y, _col);
                j++;
            }
            
            i++;
        }
        
        vertex_end(_vb);
        array_push(source_array, 
        {
            x: arg0,
            y: arg1,
            vb: _vb,
            faction: arg3,
            time: 1
        });
    };
    
    static list_update = function()
    {
        var _count = array_length(source_array);
        
        for (var i = 0; i < _count; i++)
        {
            var _source = source_array[i];
            
            if (_source.time <= 0)
            {
                vertex_delete_buffer(_source.vb);
                array_delete(source_array, i, 1);
                i--;
                _count--;
            }
            else
            {
                _source.time--;
            }
        }
    };
    
    static list_draw = function()
    {
        var _count = array_length(source_array);
        
        for (var i = 0; i < _count; i++)
        {
            with (source_array[i])
            {
                vertex_submit(vb, pr_trianglelist, -1);
                draw_text(x * 26, y * 26, faction);
            }
        }
    };
    
    static vertex_format_init = function()
    {
        if (!variable_global_exists("__noise_debug_format"))
        {
            vertex_format_begin();
            vertex_format_add_position();
            vertex_format_add_color();
            global.__noise_debug_format = vertex_format_end();
        }
    };
    
    static vertex_add = function(arg0, arg1, arg2, arg3, arg4)
    {
        vertex_position(arg0, arg1, arg2);
        vertex_color(arg0, arg3, arg4);
    };
    
    static cell_add = function(arg0, arg1, arg2, arg3)
    {
        var _x = arg1 * 26;
        var _y = arg2 * 26;
        var _a = 0.15;
        vertex_add(arg0, _x, _y, arg3, _a);
        vertex_add(arg0, _x + 26, _y, arg3, _a);
        vertex_add(arg0, _x + 26, _y + 26, arg3, _a);
        vertex_add(arg0, _x, _y, arg3, _a);
        vertex_add(arg0, _x, _y + 26, arg3, _a);
        vertex_add(arg0, _x + 26, _y + 26, arg3, _a);
    };
    
    source_array = [];
    vertex_format_init();
}
