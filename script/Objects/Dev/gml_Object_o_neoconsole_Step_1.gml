if (fullview)
{
    var _diff = mouse_wheel_down() - mouse_wheel_up();
    
    if (_diff == 0 && !(keyboard_check(vk_pagedown) && keyboard_check(vk_pageup)))
        _diff = (scr_keyboard_check_continuous(34) - scr_keyboard_check_continuous(33)) * min_scroll_requirement;
    
    if (_diff != 0 && !scroll_hover_active)
    {
        if (device_mouse_y_to_gui(0) >= command_shortcut_panel_start)
        {
            command_shortcut_scroll += (_diff * 12);
            command_shortcut_scroll = clamp(command_shortcut_scroll, 0, command_shortcut_panel_end);
        }
        else
        {
            scroll -= _diff;
            self.__clamp_scroll();
        }
    }
    
    cursor_blink = (cursor_blink + (delta_time / game_get_speed(gamespeed_microseconds))) % 60;
    var _cursor_last = input.cursor_position;
    var _updated = input.update();
    var _changes_count = 0;
    
    if (_updated || _cursor_last != input.cursor_position)
    {
        var _length = string_length(input.contents);
        _changes_count = input_length_last - _length;
        cursor_blink = 20;
        
        if (command_history_mode)
        {
            command_history_index = 0;
            command_history_buffer = undefined;
            command_history_mode = false;
        }
        
        if (command_autocomplete_active)
            __command_autocomplete_reset();
    }
    
    if (command_autocomplete_suppress)
    {
        command_autocomplete_suppress = false;
        _updated = false;
    }
    
    input.move_blocked = false;
    
    if (!input.is_empty())
    {
        if (!command_autocomplete_active && (_updated || command_autocomplete_parameter_last != input.cursor_position))
        {
            var _info = input.get_autocompletion_info();
            var _selection = _info.selection;
            var _index = _selection.index;
            var _tokens = _info.tokens;
            var _sort_numerically = false;
            
            if (_index == -1 && input.cursor_position > 0)
                _index = array_length(_tokens) - 1;
            
            if (_index != -1 && _selection.index == _index)
            {
                var _group_name = undefined;
                var _handler_function = undefined;
                command_autocomplete_message = undefined;
                command_autocomplete_index_shift = 0;
                
                if (_index > 0)
                {
                    var _command = __parse_command_name(input.contents);
                    var _cmd = scr_console_command_registery_get(_command);
                    
                    if (execution_mode == UnknownEnum.Value_0)
                    {
                        if (_command == "drop" || _command == "Drop")
                        {
                            _group_name = "droppable_items";
                        }
                        else if (__is_undefined(_cmd) && _command != "execute")
                        {
                            command_autocomplete_message = "(unknown command)";
                        }
                        else if (_command == "execute" && ((_index == 1 && string_starts_with(_tokens[_index], "with(")) || (_index == 2 && _tokens[_index - 1] == "with")))
                        {
                            _group_name = "object_index";
                        }
                        else
                        {
                            var _args = _cmd.argument_list;
                            var _arg_index = _index - 1;
                            
                            if (_arg_index >= 0 && array_length(_args) > _arg_index)
                            {
                                var _arg = _args[_arg_index];
                                var _type = variable_struct_get(_arg, "type");
                                var _message = undefined;
                                
                                switch (_type)
                                {
                                    case "quest_task":
                                        if (_index == 0)
                                            _message = "(quest task)";
                                        else
                                            _group_name = "quest_task_" + string(_tokens[_index - 1]);
                                        
                                        _sort_numerically = true;
                                        break;
                                    
                                    case "number":
                                    case "string":
                                    case "boolean":
                                    case "message_string":
                                        var _arg_hints = _cmd.print_usage(true);
                                        
                                        if (is_array(_arg_hints))
                                        {
                                            if (_arg_index < array_length(_arg_hints))
                                            {
                                                var _hint_selected = _arg_hints[_arg_index];
                                                _arg_hints[_arg_index] = "[ >" + string_copy(string_upper(_hint_selected), 2, string_length(_hint_selected) - 2) + "< ]";
                                            }
                                            
                                            _message = _command + " " + string_join_ext(" ", _arg_hints);
                                        }
                                        else
                                        {
                                            _message = _command;
                                        }
                                        
                                        break;
                                    
                                    default:
                                        _group_name = _type;
                                        break;
                                }
                                
                                command_autocomplete_message = _message;
                            }
                        }
                        
                        if (is_struct(_cmd) && !__is_undefined(_cmd.autocompletion_handler))
                            _handler_function = _cmd.autocompletion_handler;
                    }
                }
                else
                {
                    _group_name = "console_commands";
                }
                
                var _display_count = global.window_width / 120;
                var _lookup_string = _tokens[_index];
                autocomplete_hint_prepend = undefined;
                var _group_items;
                
                if (_group_name == "object_index")
                {
                    var _time = get_timer();
                    var _found_map = {};
                    var _object_list = autocomplete_object_hints;
                    _group_items = [];
                    
                    if (string_char_at(_lookup_string, 1) == "(")
                    {
                        _lookup_string = string_delete(_lookup_string, 1, 1);
                        autocomplete_hint_prepend = "(";
                    }
                    
                    if (string_starts_with(_lookup_string, "with("))
                    {
                        _lookup_string = string_delete(_lookup_string, 1, 5);
                        autocomplete_hint_prepend = "with(";
                    }
                    
                    if (is_array(autocomplete_object_hint_list) && !_updated)
                    {
                        _group_items = autocomplete_object_hint_list;
                    }
                    else
                    {
                        with (all)
                        {
                            var _object_name = object_get_name(object_index);
                            
                            if (variable_struct_exists(_found_map, _object_name))
                                continue;
                            
                            var _hint = variable_struct_get(_object_list, _object_name);
                            
                            if (__is_undefined(_hint))
                            {
                                _hint = new ConsoleAutoHint(_object_name, _object_name, object_get_sprite(object_index));
                                variable_struct_set(_object_list, _object_name, _hint);
                            }
                            
                            array_push(_group_items, _hint);
                            variable_struct_set(_found_map, _object_name, true);
                            var _parent_index = object_get_parent(object_index);
                            
                            while (object_exists(_parent_index))
                            {
                                _object_name = object_get_name(_parent_index);
                                
                                if (variable_struct_exists(_found_map, _object_name))
                                    break;
                                
                                _hint = variable_struct_get(_object_list, _object_name);
                                
                                if (__is_undefined(_hint))
                                {
                                    _hint = new ConsoleAutoHint(_object_name, _object_name, object_get_sprite(_parent_index));
                                    variable_struct_set(_object_list, _object_name, _hint);
                                }
                                
                                array_push(_group_items, _hint);
                                variable_struct_set(_found_map, _object_name, true);
                                _parent_index = object_get_parent(_parent_index);
                            }
                        }
                    }
                    
                    autocomplete_object_hint_list = _group_items;
                }
                else
                {
                    _group_items = GroupGet(_group_name);
                }
                
                var _autocomplete_items = scr_console_find_hints(_lookup_string, _group_items, _display_count);
                
                if (!__is_undefined(_handler_function))
                {
                    var _result = _handler_function(_autocomplete_items, _index, _tokens, _group_name);
                    
                    if (is_array(_result))
                        _autocomplete_items = _result;
                }
                
                if (_sort_numerically && is_array(_autocomplete_items))
                {
                    array_sort(_autocomplete_items, function(arg0, arg1)
                    {
                        var _x = string_length(string_digits(arg0.name_lower));
                        var _y = string_length(string_digits(arg1.name_lower));
                        
                        if (_x != _y)
                            return sign(_x - _y);
                        
                        if (arg0.name_lower == arg1.name_lower)
                            return 0;
                        
                        return (arg0.name_lower > arg1.name_lower) ? 1 : -1;
                    });
                }
                
                command_autocomplete_hints = _autocomplete_items;
            }
            else
            {
                command_autocomplete_hints = undefined;
                autocomplete_hint_prepend = undefined;
            }
            
            if (is_array(command_autocomplete_hints))
            {
                var _hints = command_autocomplete_hints;
                var _count = array_length(_hints);
                
                if (_count == 0 || (_index >= 0 && _count == 1 && _hints[0] == _tokens[_index]))
                {
                    command_autocomplete_hints = undefined;
                    autocomplete_hint_prepend = undefined;
                }
            }
            
            command_autocomplete_parameter_last = input.cursor_position;
            command_autocomplete_info = _info;
        }
        
        if (is_array(command_autocomplete_hints) && array_length(command_autocomplete_hints))
        {
            var _kh = 0;
            var _kv = 0;
            
            if (command_autocomplete_active)
                input.move_blocked = true;
            
            if (keyboard_check(vk_right) ^^ keyboard_check(vk_left))
            {
                _kh = scr_keyboard_check_continuous(39) - scr_keyboard_check_continuous(37);
            }
            else if (!command_history_mode && keyboard_check(vk_down) ^^ keyboard_check(vk_up))
            {
                _kv = keyboard_check(vk_down) - keyboard_check(vk_up);
                keyboard_clear(vk_down);
                keyboard_clear(vk_up);
            }
            
            if (command_autocomplete_active && _kv < 0)
            {
                command_autocomplete_active = false;
                command_autocomplete_index = -1;
            }
            else if (scr_keyboard_check_continuous(9) || command_autocomplete_active ? (_kh != 0) : (_kv > 0))
            {
                var _change = 1;
                
                if (command_autocomplete_active && _kh != 0)
                    _change = _kh;
                else if (keyboard_check(vk_shift))
                    _change = -1;
                
                command_autocomplete_index += _change;
                
                if (command_autocomplete_index < 0)
                {
                    if (_kh == 0)
                        command_autocomplete_index = array_length(command_autocomplete_hints) - 1;
                    else
                        command_autocomplete_index = 0;
                }
                else if (command_autocomplete_index >= array_length(command_autocomplete_hints))
                {
                    if (_kh == 0)
                        command_autocomplete_index = 0;
                    else
                        command_autocomplete_index = array_length(command_autocomplete_hints) - 1;
                }
                
                var _option = command_autocomplete_hints[command_autocomplete_index + command_autocomplete_index_shift];
                
                if (is_struct(command_autocomplete_info))
                {
                    var _info = command_autocomplete_info;
                    var _value = string(_option.value);
                    var _tokens = _info.tokens;
                    var _selection = _info.selection;
                    var _index = _selection.index;
                    
                    if (_index == -1)
                        _index = array_length(_tokens) - 1;
                    
                    if (is_string(autocomplete_hint_prepend))
                    {
                        _value = autocomplete_hint_prepend + _value;
                        
                        if (string_ends_with(autocomplete_hint_prepend, "("))
                            _value += ")";
                    }
                    
                    _tokens[_index] = _value;
                    input.contents = string_join_ext(" ", _tokens);
                    input.cursor_position = _selection.start + string_length(_value);
                    input.update_cursor_line_position();
                }
                
                command_autocomplete_active = true;
                keyboard_clear(vk_tab);
            }
        }
        
        if (keyboard_check_pressed(vk_enter) && !keyboard_check(vk_alt))
        {
            var _message = string_trim(input.contents);
            var _execution_mode = execution_mode;
            print_set_style(UnknownEnum.Value_50311602);
            print(">", _message);
            print_reset_style();
            var _autocompletion = undefined;
            
            if (execution_mode == UnknownEnum.Value_0)
                _autocompletion = [command_autocomplete_active, command_autocomplete_hints, command_autocomplete_index, command_autocomplete_cursor_last, command_autocomplete_parameter_last, command_autocomplete_info];
            
            scroll = 0;
            self.__history_save(_message, _autocompletion);
            event_user(10);
            
            if (_execution_mode != UnknownEnum.Value_0)
            {
                if (string_pos(" ", _message) == 0 && is_struct(scr_console_command_registery_get(_message)))
                    _execution_mode = UnknownEnum.Value_0;
                else if (string_starts_with(_message, "="))
                    _message = string_replace(_message, "=", "return ");
            }
            
            if (_execution_mode == UnknownEnum.Value_1)
            {
            }
            else if (_execution_mode == UnknownEnum.Value_2)
            {
            }
            else
            {
            }
            
            command_history_index = 0;
            command_history_buffer = undefined;
            command_history_mode = false;
            __command_autocomplete_reset();
            print_reset_style();
            input.reset();
            keyboard_clear(vk_enter);
        }
    }
    else
    {
        __command_autocomplete_reset();
    }
    
    if (keyboard_check(vk_up) ^^ keyboard_check(vk_down))
    {
        var _length = array_length(command_history);
        var _change = scr_keyboard_check_continuous(40) - scr_keyboard_check_continuous(38);
        
        if (_length > 0)
        {
            if (!command_history_mode)
            {
                command_history_buffer = input.contents;
                command_history_mode = true;
                command_history_index = -1;
            }
            else if (command_history_index == 0 && _change > 0)
            {
                input.contents = command_history_buffer ?? "";
                input.cursor_position = string_length(input.contents) + 1;
                input.update_cursor_line_position();
                command_history_buffer = undefined;
                command_history_mode = false;
                _change = 0;
            }
            
            if (_change != 0 && (_change < 0 || command_history_index > 0))
            {
                command_history_index = clamp(command_history_index - _change, 0, _length - 1);
                var _command = command_history[command_history_index];
                
                if (execution_mode == UnknownEnum.Value_0)
                {
                    var _autocompletion = command_history_autocompl[command_history_index];
                    
                    if (is_array(_autocompletion))
                    {
                        command_autocomplete_active = _autocompletion[0];
                        command_autocomplete_hints = _autocompletion[1];
                        command_autocomplete_index = _autocompletion[2];
                        command_autocomplete_cursor_last = _autocompletion[3];
                        command_autocomplete_parameter_last = _autocompletion[4];
                        command_autocomplete_info = _autocompletion[5];
                        command_autocomplete_suppress = true;
                    }
                    else
                    {
                        self.__command_autocomplete_reset();
                    }
                }
                
                input.contents = _command;
                input.cursor_position = string_length(_command) + 1;
                input.update_cursor_line_position();
                cursor_blink = 20;
            }
        }
        
        keyboard_clear(vk_up);
        keyboard_clear(vk_down);
    }
    
    if (keyboard_check_pressed(vk_escape))
        __disable_fullview();
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_50311602 = 50311602
}
