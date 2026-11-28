var _offset_left = 0;
var _offset_top = 0;
var _offset_right = 0;
var _offset_bottom = 0;

if (global.displayMode == "windowed")
{
    _offset_left = global.gameframe_offset_left + 1;
    _offset_top = global.gameframe_offset_top + 20;
    _offset_right = global.gameframe_offset_right + 3;
    _offset_bottom = global.gameframe_offset_bottom;
}

var _w = display_get_gui_width() - _offset_right;
var _h = display_get_gui_height() - _offset_bottom;
var _previous_font = draw_get_font();
var _display_count = message_display_count;
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _scroll_pos = floor(scroll);
var _fw = fullview;

if (global.displayMode == "fullscreenBorderless" || global.displayMode == "fullscreenExclusive")
{
    _w = global.window_width;
    _h = global.window_height;
}

draw_set_font(input.current_font);
var _string_height = string_height("Aa");
var _bottom_offset = bottom_panel_offset;
var _traceback = global.__console_traceback;
var _traceback_length = array_length(_traceback);
var _xpos = _offset_left + 6;
var _ypos = _h - _bottom_offset;

if (_string_height < 1)
{
    show_error("Invalid character height, please make sure the console font is set correctly.", true);
    exit;
}

var _start = _scroll_pos;
var _animation_speed = 0.85;
var _end = min(_traceback_length, _start + _display_count);
var _panel_level = 40;

if (fullview)
{
    scroll_panel_fill = lerp(scroll_panel_fill, 0, _animation_speed);
    _panel_level = min(_h * 0.1, 200);
    var _max_possible = _h / _string_height;
    _end = min(_traceback_length, _start + _max_possible);
    draw_set_alpha(0.33);
    draw_set_color(c_black);
    draw_rectangle(_xpos, 0, _w, _ypos + _string_height, false);
    draw_set_alpha(1);
    draw_rectangle(_offset_left, _ypos, _w, _h + _string_height, false);
    draw_rectangle(_offset_left, _offset_top, _xpos - 1, _ypos, false);
    draw_set_color(c_white);
    var _scroll_max = _traceback_length - min_scroll_requirement;
    var _scroll_current = scroll;
    var _slider_size = _ypos;
    var _slider_area = _ypos;
    var _slider_xpos = 0;
    
    if (_scroll_max > 0)
    {
        _slider_size = _ypos / _scroll_max;
        _slider_area = _ypos - _offset_top;
        var _slider_progress = _scroll_current / _scroll_max;
        var _slider_pos = _slider_progress * (_slider_area - _slider_size);
        var _sp = _ypos - _slider_pos;
        var _slider_width = ((_xpos - 1) * 0.33) + (_xpos * 0.67 * scroll_hover_anim);
        draw_rectangle(_offset_left + _slider_xpos, _sp - _slider_size, _offset_left + _slider_width, _sp, false);
    }
    
    if (((_my < _ypos && _mx <= _xpos) || scroll_hover_active) && _scroll_max > 0)
    {
        scroll_hover_anim = lerp(scroll_hover_anim, 1, 0.2);
        
        if (mouse_check_button(mb_left) || scroll_hover_active)
        {
            scroll = _scroll_max * (1 - (max(0, _my - (_offset_top * 0.5)) / _ypos));
            scroll_hover_active = true;
            self.__clamp_scroll();
        }
    }
    else
    {
        scroll_hover_anim = lerp(scroll_hover_anim, 0, 0.35);
    }
    
    if (!mouse_check_button(mb_left))
        scroll_hover_active = false;
}
else
{
    scroll_panel_fill = lerp(scroll_panel_fill, _xpos, _animation_speed);
}

bottom_panel_offset = round(lerp(bottom_panel_offset, _panel_level, _animation_speed));
draw_set_halign(fa_left);
draw_set_valign(fa_top);
var _filler = round(scroll_panel_fill);

if (_fw || global.__console_output_traceback_display)
{
    for (var i = _start; i < _end; i++)
    {
        var _line = _traceback[i];
        var _appeared_at = _line.appeared_at;
        var _alpha = _fw ? 1 : min(1, (_line.disappears_at - current_time - (i * 100)) * 0.001);
        
        if (_alpha <= 0 || (_line.style == UnknownEnum.Value_50331647 && !_fw))
            continue;
        
        var _col = variable_struct_get(_line, "background_color");
        var _back_color = _fw ? merge_color(_col, c_black, 0.67) : _col;
        var _message = _line.message;
        var _width = string_width_ext(_message, _string_height, _w);
        var _height = string_height_ext(_message, _string_height, _w);
        _ypos -= _height;
        draw_set_color(_back_color);
        
        if (_filler > 0)
        {
            draw_set_alpha(_alpha * 0.5);
            
            if (_back_color == 0)
                draw_set_color(c_dkgray);
            else
                draw_set_color(_back_color);
            
            draw_rectangle(_xpos - _filler, _ypos, _xpos - 1, (_ypos + _height) - 1, false);
        }
        
        draw_set_color(_back_color);
        draw_set_alpha(_fw ? 1 : (_alpha * 0.3));
        var _xpos2 = _xpos + _width + 4;
        var _ypos2 = (_ypos + _height) - 1;
        draw_rectangle(_xpos, _ypos, _xpos2, _ypos2, false);
        draw_set_alpha(_alpha);
        draw_set_color(_line.font_color);
        draw_text_ext(_xpos + 2, _ypos, _message, _string_height, _w);
        
        if ((_appeared_at + 200) > current_time && !_line.shine_disabled)
        {
            if (_fw)
            {
                _line.shine_disabled = true;
            }
            else
            {
                var _appear_shine = clamp(1 - ((current_time - _appeared_at) / 200), 0, 1);
                draw_set_alpha(draw_get_alpha() * _appear_shine * 0.5);
                draw_set_color(make_color_hsv(color_get_hue(_line.font_color), color_get_saturation(_line.font_color), 255));
                draw_rectangle(_xpos, _ypos, _xpos2, _ypos2, false);
            }
        }
        
        if (_ypos <= _offset_top)
            break;
    }
}

draw_set_color(c_white);
draw_set_alpha(1);
var _sh, _sw;

if (fullview)
{
    var _scale = 1;
    _sw = string_width("A") * _scale;
    _sh = string_height("A") * _scale;
    var _px_start = _xpos + (_sw * 2) + 3;
    var _px = _px_start;
    var _py = _h - _bottom_offset;
    var _str = string(input.contents);
    var _cr = input.cursor_position;
    var _string_length = string_length(_str);
    var _cx = _px + (input.cursor_line_position * _scale);
    var _edge = _px + (_sw * ((_string_length - (_string_length - _cr)) + 10));
    var _border = _w - min(_w * 0.075, 100);
    var _is_offseted = false;
    
    if (_edge > _border)
    {
        var _offset = _border - _edge;
        _is_offseted = true;
        _px += _offset;
        _cx += _offset;
    }
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    if (input.has_selection_string())
    {
        _start = input.get_selection_start();
        _end = input.get_selection_end();
        var _half = _sh * 0.5;
        var _sx = _px - _sw;
        var _sy = _py + _half;
        draw_set_alpha(0.5);
        draw_set_color(#6969FF);
        draw_rectangle(_sx + (_start * _sw), _sy - _half, _sx + (_end * _sw), _sy + _half, false);
        draw_set_alpha(1);
    }
    
    if (execution_mode == UnknownEnum.Value_1)
        draw_set_color(#BEDFFF);
    else if (execution_mode == UnknownEnum.Value_2)
        draw_set_color(#FFE0C2);
    else
        draw_set_color(c_white);
    
    draw_text_transformed(_px - _sw - 4, _py, ">", _scale, _scale, 0);
    draw_set_halign(fa_left);
    draw_text_transformed(_px, _py, _str, _scale, _scale, 0);
    draw_set_alpha(0.5);
    __gpu_set_blendmode(1);
    self.__draw_cursor(_cx, _py, _scale);
    __gpu_set_blendmode(0);
    draw_set_alpha(1);
    
    if (!input.is_empty())
    {
        draw_set_halign(fa_right);
        var _count = max(2, string_length(string(string_length(input.contents))));
        var _cursor_position_text = string_pad_start(input.cursor_position, _count, "0") + ":" + string_pad_start(string_length(input.contents), _count, "0");
        var _x2 = _w;
        var _y2 = _py + _sh;
        var _x1 = _x2 - (string_width(_cursor_position_text) * _scale) - _sw;
        var _y1 = _py;
        
        if (string_width(_str) >= (_w - (_sw * 10)))
        {
            draw_set_color(c_black);
            draw_rectangle(_x1, _y1, _x2, _y2, false);
            __gpu_set_blendmode(3);
            draw_rectangle_color(_x1 - (_sw * 5), _y1, _x1 + 1, _y2, c_black, c_white, c_white, c_black, false);
            __gpu_set_blendmode(0);
            var _slider_area = _x1 - _px_start;
            var _slider_size = _slider_area / _string_length;
            var _slider_progress = _cr / _string_length;
            var _slider_pos = _slider_area * _slider_progress;
            var _slider_xpos = _px_start + _slider_pos;
            draw_set_color(#1F1F1F);
            draw_rectangle(_px_start, _py + _sh + 2, _x1, _py + _sh + 3, false);
            draw_set_color(c_dkgray);
            draw_rectangle(_slider_xpos - _slider_size, _py + _sh, _slider_xpos, _py + _sh + 6, false);
        }
        
        draw_set_color(c_dkgray);
        draw_text_transformed(_x2, _y1, _cursor_position_text, _scale, _scale, 0);
    }
    
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    var _shortcut_count = array_length(command_shortcut_list);
    
    if (is_array(command_autocomplete_hints))
    {
        draw_set_color(c_gray);
        _px = _px_start;
        _py = (_h - _bottom_offset) + _sh;
        var _count = array_length(command_autocomplete_hints);
        
        for (var i = 0; i < _count; i++)
        {
            var _hint = command_autocomplete_hints[i];
            var _name = string(_hint.name);
            _str = _name + ((i < (_count - 1)) ? ", " : "");
            var _step = string_width(_str) * _scale;
            var _spr = -1;
            var _img = 0;
            
            if (is_string(_hint.sprite))
            {
                _spr = __asset_get_index(_hint.sprite);
                
                if (sprite_exists(_spr))
                {
                    _img = _hint.subimage;
                    _step += _sh;
                }
                else
                {
                    _spr = -1;
                }
            }
            
            if ((_px + _step) >= _w)
            {
                _px = _px_start;
                _py += _sh;
            }
            
            if (_spr >= 0)
            {
                var _ox = sprite_get_xoffset(_spr);
                var _oy = sprite_get_yoffset(_spr);
                sprite_set_offset(_spr, 0, 0);
                var _xs = _sh / sprite_get_width(_spr);
                var _ys = _sh / sprite_get_height(_spr);
                draw_sprite_ext(_spr, _img, _px - 6, _py, _xs, _ys, 0, (command_autocomplete_index == i) ? c_white : c_gray, 1);
                sprite_set_offset(_spr, _ox, _oy);
                _px += _sh;
            }
            
            draw_text(_px, _py, _str);
            
            if (command_autocomplete_index == i)
            {
                draw_set_color(c_white);
                draw_text(_px, _py, _name);
                draw_set_color(c_gray);
            }
            
            _px += _step;
        }
        
        draw_set_color(c_white);
    }
    else if (is_string(command_autocomplete_message))
    {
        draw_set_color(c_gray);
        _px = _px_start;
        _py = (_h - _bottom_offset) + _sh;
        draw_text(_px, _py, string(command_autocomplete_message));
        draw_set_color(c_white);
    }
    else if (input.is_empty() && _shortcut_count > 0)
    {
        var _shortcut_start = 0;
        var _list = command_shortcut_list;
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        var _release = mouse_check_button_released(mb_left);
        var _surface_x = _sw;
        var _surface_y = (_h - _bottom_offset) + _sh + 12;
        command_shortcut_panel_start = _surface_y;
        
        if (!surface_exists(command_shortcut_surface))
            command_shortcut_surface = surface_create(_w - _xpos, command_shortcut_height);
        
        surface_set_target(command_shortcut_surface);
        draw_clear_alpha(c_black, 1);
        _px = _shortcut_start;
        _py = -command_shortcut_scroll;
        
        for (var i = 0; i < _shortcut_count; i++)
        {
            var _shortcut = _list[i];
            var _name = _shortcut.name;
            var _width = string_width(_name);
            var _step = (_width + 24) * _scale;
            
            if ((_px + _step) >= _w)
            {
                _px = _shortcut_start;
                _py += (_sh + 4);
            }
            
            var _offset = 0;
            var _x1 = _px;
            var _y1 = _py;
            var _x2 = _x1 + _step;
            var _y2 = _y1 + _sh;
            
            if (_y2 > 0)
            {
                var _pointed = point_in_rectangle(_mx - _surface_x, _my - _surface_y, _x1, _y1, _x2, _y2);
                
                if (_pointed)
                {
                    if (mouse_check_button(mb_left))
                        _offset = 1;
                    
                    if (_release)
                    {
                        if (!keyboard_check(vk_shift))
                        {
                            if (!_shortcut.silent)
                            {
                                print_set_style(UnknownEnum.Value_50311602);
                                
                                if (is_array(_shortcut.command))
                                    print("$", string_join_ext("\n$ ", _shortcut.command));
                                else
                                    print("$", _shortcut.command);
                            }
                        }
                        else
                        {
                            var _cmd = _shortcut.command;
                            
                            if (is_array(_cmd) && array_length(_cmd) == 1)
                                input.contents = string(_cmd[0]);
                            else
                                input.contents = _cmd;
                            
                            input.set_cursor_position(string_length(input.contents) + 1);
                        }
                        
                        _release = false;
                        print_reset_style();
                    }
                }
                
                draw_set_color(_pointed ? c_white : c_gray);
                draw_roundrect_ext(_x1, _y1 + _offset, _x2, _y2 + _offset, 4, 4, !_pointed);
                draw_set_color(_pointed ? c_black : c_white);
                draw_text(_x1 + (_step * 0.5), _y1 + _offset + (_sh * 0.5) + 2, _name);
            }
            
            _px += (_step + 6);
        }
        
        __surface_reset_target();
        command_shortcut_panel_end = _py + command_shortcut_scroll;
        draw_surface(command_shortcut_surface, _surface_x, _surface_y);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        draw_set_color(c_white);
    }
}

if (fullview)
{
    draw_set_color(c_dkgray);
    draw_set_halign(fa_right);
    draw_set_valign(fa_top);
    
    if (keyboard_check(vk_alt))
    {
        var _py = _offset_top;
        draw_text(_w, _py, "[F1] toggle Regular commands mode");
        _py += _sh;
        draw_text(_w - (_sw * 34), _offset_top + (_sh * execution_mode), ">");
    }
    else
    {
        draw_text(_w, _offset_top, "Hold [Alt] for shortcuts");
    }
    
    draw_set_color(c_white);
    draw_set_halign(fa_left);
}

draw_set_font(_previous_font);

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_50311602 = 50311602,
    Value_50331647 = 50331647
}
