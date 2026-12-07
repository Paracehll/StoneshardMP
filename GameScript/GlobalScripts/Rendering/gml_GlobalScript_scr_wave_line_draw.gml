function scr_wave_line_draw(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7 = 1)
{
    if (global.__wave_line_buffer == -4)
    {
        var _vertex = function(arg0, arg1, arg2, arg3, arg4)
        {
            vertex_position_3d(arg0, arg1, arg2, arg3);
            vertex_normal(arg0, arg4, 0, 0);
        };
        
        var _count = 16;
        var _buffer = vertex_create_buffer();
        vertex_begin(_buffer, global.__wave_line_format);
        
        for (var i = 0; i < _count; i++)
        {
            var _x = i / _count;
            var _x_next = (i + 1) / _count;
            var _height = sin(_x * pi);
            var _height_next = sin(_x_next * pi);
            _vertex(_buffer, _x, -1, _height, _x);
            _vertex(_buffer, _x_next, -1, _height_next, _x_next);
            _vertex(_buffer, _x, 1, _height, _x);
            _vertex(_buffer, _x, 1, _height, _x);
            _vertex(_buffer, _x_next, -1, _height_next, _x_next);
            _vertex(_buffer, _x_next, 1, _height_next, _x_next);
        }
        
        vertex_end(_buffer);
        global.__wave_line_buffer = _buffer;
        global.__wave_line_u_transitions = shader_get_uniform(shd_wave_line, "u_transitions");
        global.__wave_line_u_scale = shader_get_uniform(shd_wave_line, "u_scale");
        global.__wave_line_u_angle = shader_get_uniform(shd_wave_line, "u_angle");
        global.__wave_line_u_alpha_border = shader_get_uniform(shd_wave_line, "u_alpha_border");
        global.__wave_line_u_color = shader_get_uniform(shd_wave_line, "u_color");
    }
    
    var _distance = point_distance(arg0, arg1, arg2, arg3);
    var _direction = point_direction(arg0, arg1, arg2, arg3);
    shader_set(shd_wave_line);
    global.__wave_line_transitions[0] = arg0;
    global.__wave_line_transitions[1] = arg1;
    global.__wave_line_transitions[2] = arg2;
    global.__wave_line_transitions[3] = arg3;
    shader_set_uniform_f_array(global.__wave_line_u_transitions, global.__wave_line_transitions);
    global.__wave_line_scale[0] = arg4;
    var _p = _distance / 26;
    global.__wave_line_scale[1] = (power(_p, 2) / 3) * arg7;
    shader_set_uniform_f_array(global.__wave_line_u_scale, global.__wave_line_scale);
    shader_set_uniform_f(global.__wave_line_u_angle, (_direction / 180) * pi);
    var _border = min(32, _distance / 2) / _distance;
    shader_set_uniform_f(global.__wave_line_u_alpha_border, _border);
    global.__wave_line_color[0] = color_get_red(arg5) / 255;
    global.__wave_line_color[1] = color_get_green(arg5) / 255;
    global.__wave_line_color[2] = color_get_blue(arg5) / 255;
    global.__wave_line_color[3] = arg6;
    shader_set_uniform_f_array(global.__wave_line_u_color, global.__wave_line_color);
    vertex_submit(global.__wave_line_buffer, pr_trianglelist, -1);
    shader_reset();
}

vertex_format_begin();
vertex_format_add_position_3d();
vertex_format_add_normal();
global.__wave_line_format = vertex_format_end();
global.__wave_line_buffer = -4;
global.__wave_line_u_color = -4;
global.__wave_line_u_transitions = -4;
global.__wave_line_u_scale = -4;
global.__wave_line_u_angle = -4;
global.__wave_line_u_alpha_border = -4;
global.__wave_line_color = [1, 1, 1, 1];
global.__wave_line_transitions = [0, 0, 0, 0];
global.__wave_line_scale = [0, 0];
