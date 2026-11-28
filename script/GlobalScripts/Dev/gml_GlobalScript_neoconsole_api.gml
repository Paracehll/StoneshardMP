global.__console_input_repeat_delay_ms = 220;
global.__console_output_traceback_display = true;
global.__console_input_autocomplete = true;
global.__console_input_puntoswitch = true;
global.__console_live_redirect = false;
global.__console_font_mode = 0;
global.__console_show_debug_message = false;
global.consoleEnabled = false;

function scr_console_command_registery_get(arg0)
{
    static __initialize = true;
    static __static_registery = scr_neoconsole_commands_map();
    static __keys = undefined;
    
    var _disable_static = false;
    var _registery = __static_registery;
    var _keys;
    
    if (__initialize || _disable_static)
    {
        _keys = variable_struct_get_names(_registery);
        var _count = array_length(_keys);
        var i = _count - 1;
        
        while (i >= 0)
        {
            var _cmd_name = _keys[i];
            var _cmd_params = variable_struct_get(_registery, _cmd_name);
            variable_struct_set(_registery, _cmd_name, new ConsoleCommand(_cmd_name, _cmd_params));
            i--;
        }
        
        __initialize = false;
    }
    
    if (arg0 == "#KEYS")
    {
        if (__is_undefined(__keys) || _disable_static)
        {
            __keys = variable_struct_get_names(_registery);
            array_map_ext(_keys, function(arg0)
            {
                return string_lower(arg0);
            });
            array_sort(__keys, true);
        }
        
        return __keys;
    }
    
    return variable_struct_get(_registery, string_lower(arg0));
}

function ConsoleCommand(arg0, arg1) constructor
{
    static white = 16777215;
    static red = make_color_rgb(194, 0, 0);
    static green = make_color_rgb(89, 219, 76);
    static gray = make_color_rgb(150, 150, 150);
    static __default_call_script = method_get_index(function()
    {
        print_set_style(UnknownEnum.Value_38817872);
        print(command_name, "has no implementation");
        print_reset_style();
    });
    static __default_help_script = method_get_index(function()
    {
        print_set_style(UnknownEnum.Value_38817872);
        print("No information available.");
        print_reset_style();
        return [["No further information is available", gray]];
    });
    
    static execute = function(arg0)
    {
        var _legacy = legacy_mode;
        var _script = script_call;
        
        with (o_neoconsole)
        {
            with (o_neoconsole)
            {
                if (_legacy)
                {
                    if (!is_array(arg0) || array_length(arg0) == 0)
                        arg0 = [""];
                    
                    return script_execute(_script, arg0) ?? false;
                }
                
                return script_execute_ext(_script, arg0) ?? false;
            }
        }
        
        return undefined;
    };
    
    static print_help = function(arg0 = [])
    {
        if (legacy_mode)
        {
            var _list = script_help();
            
            if (!is_array(_list))
            {
                print_set_style(UnknownEnum.Value_38817872);
                print("No further infromation available");
                print_reset_style();
                exit;
            }
            
            array_foreach(_list, function(arg0)
            {
                if (is_array(arg0))
                {
                    var _style = UnknownEnum.Value_50331647;
                    var _message = arg0[0];
                    
                    if (array_length(arg0) > 1)
                        _style = 33554432 | arg0[1];
                    
                    print_set_style(_style);
                    print(_message);
                }
                else if (is_string(arg0))
                {
                    print_reset_style();
                    print(arg0);
                }
            });
            exit;
        }
        
        var _script = script_help;
        
        with (o_neoconsole)
        {
            if (is_method(_script))
            {
                with (method_get_self(_script))
                    script_execute_ext(method_get_index(_script), arg0);
            }
            else
            {
                script_execute_ext(_script, arg0);
            }
        }
    };
    
    static print_usage = function(arg0)
    {
        if (legacy_mode && !arg0)
            return undefined;
        
        var _args = argument_list;
        var _argc = argument_number;
        var _arg_help = array_create(_argc, undefined);
        
        for (var i = 0; i < _argc; i++)
        {
            var _arg = _args[i];
            var _type = variable_struct_get(_arg, "type");
            var _name = variable_struct_get(_arg, "name") ?? _type;
            
            if (__is_undefined(_name))
                _name = "arg" + string(i + 1);
            
            _arg_help[i] = "[" + string(_name) + "]";
        }
        
        if (arg0)
            return _arg_help;
        
        print_set_style(UnknownEnum.Value_50313314);
        print(command_name, string_join_ext(" ", _arg_help));
        print_reset_style();
    };
    
    var _legacy = false;
    
    if (!is_struct(arg1))
    {
        if (is_numeric(arg1) && script_exists(arg1))
        {
            var _index = arg1;
            arg1 = {};
            variable_struct_set(arg1, "call", _index);
            _legacy = true;
        }
        else
        {
            show_error("Expected struct or script index as `_params` argument", true);
        }
    }
    else if (variable_struct_get(arg1, "legacy"))
    {
        _legacy = true;
    }
    
    legacy_mode = _legacy;
    command_name = arg0;
    
    if (_legacy && __is_undefined(variable_struct_get(arg1, "help")))
    {
        var _index = variable_struct_get(arg1, "call");
        
        if (script_exists(_index) && __is_undefined(ds_map_find_value(arg1, "help")))
        {
            var _help_script = __asset_get_index("scr_console_" + string(arg0) + "_help");
            
            if (script_exists(_help_script))
            {
                variable_struct_set(arg1, "brief", variable_struct_get(arg1, "brief") ?? "Legacy command - use `help {0}` for more info");
                variable_struct_set(arg1, "help", _help_script);
            }
            else
            {
                variable_struct_set(arg1, "brief", variable_struct_get(arg1, "brief") ?? "Legacy command. No help available");
            }
        }
    }
    
    script_call = variable_struct_get(arg1, "call") ?? __default_call_script;
    
    if (is_method(script_call))
        script_call = method_get_index(script_call);
    
    script_help = variable_struct_get(arg1, "help") ?? __default_help_script;
    
    if (is_method(script_help))
        script_help = method_get_index(script_help);
    
    autocompletion_handler = variable_struct_get(arg1, "autocompletion_handler");
    
    if (is_method(autocompletion_handler))
        autocompletion_handler = method_get_index(autocompletion_handler);
    
    description_full = variable_struct_get(arg1, "description") ?? "";
    description_brief = variable_struct_get(arg1, "brief") ?? "";
    argument_list = variable_struct_get(arg1, "args") ?? [];
    
    if (is_array(argument_list))
    {
        argument_number = array_length(argument_list);
        
        if (argument_number > 0)
        {
            array_map_ext(argument_list, function(arg0)
            {
                if (is_string(arg0))
                {
                    return 
                    {
                        type: arg0
                    };
                }
                
                return arg0;
            });
        }
    }
    else
    {
        argument_list = undefined;
    }
    
    if (__is_undefined(variable_struct_get(arg1, "help")))
    {
        __auto_help_string = variable_struct_get(arg1, "description") ?? variable_struct_get(arg1, "brief");
        
        if (is_string(__auto_help_string) && string_length(string_trim(__auto_help_string)) > 0)
        {
            script_help = function()
            {
                print(__auto_help_string);
            };
        }
    }
}

global.__console_traceback = [];
global.__console_traceback_error = false;
global.__console_trace_last = undefined;
global.__console_print_style = UnknownEnum.Value_50331647;

function print_set_style(arg0)
{
    global.__console_print_style = arg0;
}

function print_reset_style()
{
    global.__console_print_style = UnknownEnum.Value_50331647;
}

function print()
{
}

function print_w()
{
    exit;
    
    if (argument_count == 2)
    {
        var _argument = argument[1];
        _argument = undefined;
    }
}

function print_e()
{
    exit;
    
    if (argument_count == 2)
    {
        var _argument = argument[1];
        _argument = undefined;
    }
}

function print_i()
{
    exit;
    
    if (argument_count == 2)
    {
        var _argument = argument[1];
        _argument = undefined;
    }
}

function print_s()
{
    exit;
    
    if (argument_count == 2)
    {
        var _argument = argument[1];
        _argument = undefined;
    }
}

function ConsoleTextInput(arg0) constructor
{
    static reset = function(arg0 = true)
    {
        if (arg0)
            history = [];
        
        contents = "";
        cursor_position = 1;
        cursor_line_position = 0;
        selection_start = -1;
    };
    
    static __check_key = scr_keyboard_check_continuous;
    
    static __classify_character = function(arg0)
    {
        switch (arg0)
        {
            case "!":
            case "@":
            case "#":
            case "$":
            case "(":
            case "{":
            case "[":
            case "\"":
            case "%":
            case "^":
            case "&":
            case "*":
            case ")":
            case "}":
            case "]":
            case "'":
            case "`":
            case ".":
            case "?":
            case "\\":
            case "|":
            case "/":
            case "=":
            case ",":
                return 1;
            
            case " ":
                return 2;
            
            default:
                return 3;
        }
    };
    
    static update_cursor_line_position = function()
    {
        var _f = draw_get_font();
        draw_set_font(current_font);
        cursor_line_position = string_width(string_copy(contents, 1, cursor_position - 1));
        draw_set_font(_f);
    };
    
    static has_selection_string = function()
    {
        if (selection_start == -1 || cursor_position == selection_start)
            return false;
        
        return true;
    };
    
    static get_selection_string_slice = function()
    {
        if (selection_start == -1 || cursor_position == selection_start)
            return "";
        
        var _start = min(cursor_position, selection_start);
        var _end = max(cursor_position, selection_start);
        return string_copy(contents, _start, _end - _start);
    };
    
    static get_selection_start = function()
    {
        return min(cursor_position, selection_start);
    };
    
    static get_selection_end = function()
    {
        return max(cursor_position, selection_start);
    };
    
    static delete_selection_string = function()
    {
        if (selection_start == -1 || cursor_position == selection_start)
            return "";
        
        var _start = min(cursor_position, selection_start);
        var _end = max(cursor_position, selection_start);
        var _count = _end - _start;
        var _deleted = string_copy(contents, _start, _count);
        contents = string_delete(contents, _start, _count);
        cursor_position = _start;
        selection_start = -1;
        update_cursor_line_position();
        return _deleted;
    };
    
    static set_cursor_position = function(arg0)
    {
        cursor_position = arg0;
        update_cursor_line_position();
    };
    
    static is_empty = function()
    {
        return string_length(contents) == 0 || string_length(string_trim(contents)) == 0;
    };
    
    static get_autocompletion_info = function()
    {
        var _input = contents;
        var _cursor = cursor_position;
        var _selected_index = -1;
        var _start = _cursor;
        var _end = _cursor;
        var _tokens = [];
        var _position = 0;
        
        for (var _index = 0; string_length(_input) > 0; _index++)
        {
            var _last_length = string_length(_input);
            _input = string_trim_start(_input);
            var _whitespaces = _last_length - string_length(_input);
            var _endpos = string_pos(" ", _input);
            
            if (_endpos == 0)
                _endpos = string_length(_input) + 1;
            
            var _tk;
            
            if (string_char_at(_input, 1) == "\"")
            {
                var _quot = 1;
                
                while (++_quot <= string_length(_input))
                {
                    var _c = string_char_at(_input, _quot);
                    
                    if (_c == "\\")
                        _quot++;
                    else if (_c == "\"")
                        break;
                }
                
                _tk = string_copy(_input, 2, _quot - 2);
                _input = string_delete(_input, 1, _quot);
                _endpos = _quot;
            }
            else
            {
                _tk = string_copy(_input, 1, _endpos - 1);
                _input = string_delete(_input, 1, _endpos - 1);
            }
            
            _position += _endpos;
            
            if (_selected_index == -1)
            {
                if (_position >= _cursor)
                {
                    _start = (_position - _endpos) + 1;
                    _end = _position - 1;
                    _selected_index = _index;
                }
            }
            
            array_push(_tokens, _tk);
        }
        
        return 
        {
            tokens: _tokens,
            selection: 
            {
                index: _selected_index,
                start: _start,
                finish: _end
            }
        };
    };
    
    static update = function()
    {
        var _cursor_last = cursor_position;
        var _clipboard_pasting = false;
        var _word_deletion = false;
        var _updated = false;
        var _ctrl = false;
        
        if (keyboard_check(vk_control))
        {
            if (__check_key(8))
            {
                if (!has_selection_string())
                {
                    _word_deletion = true;
                    _ctrl = true;
                }
            }
            else if (__check_key(86))
            {
                keyboard_clear(ord("V"));
                
                if (clipboard_has_text())
                {
                    var _clipboard = string_replace_all(string_replace_all(string_replace_all(clipboard_get_text(), "\t", " "), "\r\n", ""), "\n", "");
                    
                    if (has_selection_string())
                    {
                        var _start = min(cursor_position, selection_start);
                        var _end = max(cursor_position, selection_start);
                        var _count = _end - _start;
                        contents = string_insert(_clipboard, string_delete(contents, _start, _count), _start);
                        cursor_position = min(string_length(contents), selection_start + string_length(_clipboard)) + 1;
                        selection_start = -1;
                    }
                    else
                    {
                        keyboard_string += _clipboard;
                        _clipboard_pasting = true;
                    }
                    
                    _updated = true;
                }
            }
            else if (__check_key(88) && has_selection_string())
            {
                keyboard_clear(ord("X"));
                var _del = delete_selection_string();
                
                if (string_length(_del))
                    clipboard_set_text(_del);
                
                _updated = true;
            }
            else if (__check_key(67))
            {
                keyboard_clear(ord("C"));
                
                if (has_selection_string())
                {
                    var _slice = get_selection_string_slice();
                    clipboard_set_text(_slice);
                }
            }
            else if (__check_key(65))
            {
                keyboard_clear(ord("A"));
                
                if (string_length(contents) > 0)
                {
                    cursor_position = string_length(contents) + 1;
                    selection_start = 1;
                }
            }
            else
            {
                _ctrl = true;
            }
        }
        
        if (!_ctrl && __check_key(8) && cursor_position > 0)
        {
            if (selection_start == -1 || selection_start == cursor_position)
            {
                var _p = cursor_position - 1;
                
                if (_p > 0)
                {
                    contents = string_delete(contents, --cursor_position, 1);
                    _updated = true;
                    
                    if (cursor_position < 1)
                        cursor_position = 1;
                }
                
                selection_start = -1;
            }
            else
            {
                delete_selection_string();
                _updated = true;
            }
        }
        
        if ((!(keyboard_check_direct(vk_left) && keyboard_check_direct(vk_right)) || _word_deletion) && string_length(contents) > 0)
        {
            var _change = __check_key(39) - __check_key(37);
            
            if (_word_deletion)
                _change = -1;
            else if (move_blocked)
                _change = 0;
            
            if (_change != 0)
            {
                var _length = string_length(contents);
                var _length_ext = _length + 1;
                var _char = cursor_position + _change;
                var _clazz = __classify_character(_char);
                var _start = cursor_position;
                
                if (keyboard_check(vk_shift))
                {
                    if (selection_start == -1)
                        selection_start = cursor_position;
                }
                else
                {
                    selection_start = -1;
                }
                
                do
                {
                    cursor_position += _change;
                    
                    if (_change)
                    {
                        cursor_position = clamp(cursor_position, 1, _length_ext);
                        
                        if (cursor_position >= _length_ext)
                            break;
                    }
                    else
                    {
                        cursor_position = clamp(cursor_position, 1, _length);
                        
                        if (cursor_position == 1)
                            break;
                    }
                    
                    if (_ctrl && __classify_character(string_char_at(contents, cursor_position + _change)) != _clazz)
                    {
                        if (_change > 0)
                            cursor_position++;
                        
                        break;
                    }
                }
                until (!_ctrl);
                
                if (_word_deletion && _start != cursor_position)
                {
                    var _count = cursor_position - _start;
                    
                    if (cursor_position < _start)
                    {
                        _count = _start - cursor_position;
                        _start = cursor_position;
                    }
                    
                    contents = string_delete(contents, _start, _count);
                    _updated = true;
                }
            }
        }
        
        var _kstr = keyboard_string;
        
        if (string_length(_kstr))
        {
            _kstr = string_replace_all(_kstr, "", "");
            
            if (string_length(_kstr))
            {
                if (global.__console_input_puntoswitch && !_clipboard_pasting)
                    _kstr = __puntoswitch(_kstr);
                
                if (selection_start != -1)
                {
                    var _start = min(cursor_position, selection_start);
                    var _end = max(cursor_position, selection_start);
                    var _count = _end - _start;
                    contents = string_insert(_kstr, string_delete(contents, _start, _count), _start);
                    cursor_position = min(string_length(contents), cursor_position, selection_start) + 1;
                    selection_start = -1;
                }
                else
                {
                    contents = string_insert(_kstr, contents, cursor_position);
                    cursor_position += string_length(_kstr);
                }
                
                _updated = true;
            }
            
            if (!keyboard_check(vk_shift) && selection_start != -1)
                selection_start = -1;
            
            keyboard_string = "";
        }
        
        if (keyboard_check_pressed(vk_end))
        {
            cursor_position = string_length(contents) + 1;
            keyboard_clear(vk_end);
        }
        else if (keyboard_check_pressed(vk_home))
        {
            cursor_position = 1;
            keyboard_clear(vk_home);
        }
        
        if (_cursor_last != cursor_position)
            update_cursor_line_position();
        
        return _updated;
    };
    
    static __puntoswitch = function(arg0)
    {
        var _finalString = "";
        var _rusKeyArray = ["й", "ц", "у", "к", "е", "н", "г", "ш", "щ", "з", "х", "ъ", "ф", "ы", "в", "а", "п", "р", "о", "л", "д", "ж", "э", "я", "ч", "с", "м", "и", "т", "ь", "б", "ю", ".", "Й", "Ц", "У", "К", "Е", "Н", "Г", "Ш", "Щ", "З", "Х", "Ъ", "Ф", "Ы", "В", "А", "П", "Р", "О", "Л", "Д", "Ж", "Э", "Я", "Ч", "С", "М", "И", "Т", "Ь", "Б", "Ю", ","];
        var _engKeyArray = ["q", "w", "e", "r", "t", "y", "u", "i", "o", "p", "[", "]", "a", "s", "d", "f", "g", "h", "j", "k", "l", ";", "'", "z", "x", "c", "v", "b", "n", "m", ",", ".", ".", "Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P", "{", "}", "A", "S", "D", "F", "G", "H", "J", "K", "L", ":", "\"", "Z", "X", "C", "V", "B", "N", "M", "<", ">", ","];
        var _keysArrayLength = array_length(_rusKeyArray);
        var _stringLength = string_length(arg0);
        
        for (var _i = 1; _i <= _stringLength; _i++)
        {
            var _char = string_char_at(arg0, _i);
            
            for (var _j = 0; _j < _keysArrayLength; _j++)
            {
                var _charRus = _rusKeyArray[_j];
                
                if (_char == _charRus)
                {
                    _char = _engKeyArray[_j];
                    break;
                }
            }
            
            _finalString += _char;
        }
        
        return _finalString;
    };
    
    current_font = arg0;
    move_blocked = false;
    reset();
}

function string_pad_end(arg0, arg1, arg2 = " ")
{
    arg0 = string(arg0);
    var _count = arg1 - string_length(arg0);
    return arg0 + string_repeat(arg2, _count);
}

function string_pad_start(arg0, arg1, arg2 = " ")
{
    arg0 = string(arg0);
    var _count = arg1 - string_length(arg0);
    return string_repeat(arg2, _count) + arg0;
}

function ConsoleAutoHint(arg0, arg1 = arg0, arg2 = undefined, arg3 = 0) constructor
{
    name = string(arg0);
    value = arg1;
    
    if (is_numeric(arg2) && sprite_exists(arg2))
        sprite = sprite_get_name(arg2);
    else if (is_string(arg2))
        sprite = arg2;
    else
        sprite = undefined;
    
    subimage = arg3;
    name_length = string_length(name);
    name_lower = string_lower(name);
    local_score = 0;
    parent_hint = undefined;
}

function scr_console_find_hints(arg0, arg1, arg2 = 20)
{
    if (!is_array(arg1) || array_length(arg1) == 0)
        return undefined;
    
    if (string_length(arg0) == 0)
    {
        _result = [];
        array_copy(_result, 0, arg1, 0, min(arg2, string_length(arg1)));
        return _result;
    }
    
    var _timer = get_timer();
    var _hint_count = array_length(arg1);
    var _sublength = string_length(arg0);
    var _matches = [];
    arg0 = string_lower(arg0);
    var i = _hint_count - 1;
    
    while (i >= 0)
    {
        var _hint = arg1[i];
        var _name = _hint.name_lower;
        
        if (string_length(_name) >= _sublength && !scr_array_contains(_matches, _hint))
        {
            var _position = string_pos(arg0, _name);
            
            if (_position == 0)
            {
            }
            else
            {
                var _length = _hint.name_length;
                var _score = _position;
                
                for (var j = _position; j <= _length; j++)
                {
                    if (string_byte_at(_name, j) == string_byte_at(arg0, j))
                        _score++;
                }
                
                if (is_struct(_hint.parent_hint))
                    _hint = _hint.parent_hint;
                
                _hint.local_score = _score;
                
                if (_score)
                    array_push(_matches, _hint);
            }
        }
        
        i--;
    }
    
    array_sort(_matches, function(arg0, arg1)
    {
        var _diff = sign(arg0.local_score - arg1.local_score);
        
        if (_diff == 0)
            return arg0.name_length - arg1.name_length;
        
        return _diff;
    });
    var _count = min(arg2, array_length(_matches));
    var _result = array_create(_count, undefined);
    i = _count - 1;
    
    while (i >= 0)
    {
        _result[i] = _matches[i];
        i--;
    }
    
    return _result;
}

function scr_string_shorten_middle(arg0, arg1 = 15)
{
    arg0 = string(arg0);
    var _length = string_length(arg0);
    
    if (arg1 <= 1 || _length <= arg1)
        return arg0;
    
    var _count = (arg1 - 3) div 2;
    return string_copy(arg0, 1, _count) + "..." + string_copy(arg0, (_length - _count) + 1, _count);
}

function scr_keyboard_check_continuous(arg0)
{
    static _key_duration = {};
    
    var _keyname = string(arg0);
    
    if (__is_undefined(variable_struct_get(_key_duration, _keyname)))
        variable_struct_set(_key_duration, _keyname, 0);
    
    var _is_available = variable_struct_get(_key_duration, _keyname) <= current_time;
    
    if (keyboard_check_pressed(arg0))
    {
        var _delay = global.__console_input_repeat_delay_ms;
        variable_struct_set(_key_duration, _keyname, current_time + _delay);
        return true;
    }
    else if (keyboard_check(arg0))
    {
        if (_is_available)
        {
            var _delay = global.__console_input_repeat_delay_ms * 0.1;
            variable_struct_set(_key_duration, _keyname, current_time + _delay);
            return true;
        }
    }
    else
    {
        variable_struct_set(_key_duration, _keyname, 0);
    }
    
    return false;
}

function scr_console_is_active()
{
    with (o_neoconsole)
        return fullview;
    
    return false;
}

function print_dslist(arg0)
{
    var _contents = string_join_ext(", ", scr_list_copy_to_array(arg0));
    print(string("ds_list {0} ({1}) [ {2} ]", arg0, ds_list_size(arg0), _contents));
}

enum UnknownEnum
{
    Value_38817872 = 38817872,
    Value_50313314 = 50313314,
    Value_50331647 = 50331647
}
