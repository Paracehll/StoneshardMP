depth = -100;
scroll = 0;
fullview = false;
message_display_count = 50;
input = new ConsoleTextInput(4);
input_length_last = 0;
scroll_hover_anim = 0;
scroll_hover_active = false;
fullview_gui_blocker = -4;
execution_mode = UnknownEnum.Value_0;
execmode_lua_available = false;
execmode_gml_available = false;
min_scroll_requirement = message_display_count / 2;
cursor_blink = 0;

__clamp_scroll = function()
{
    var _length = array_length(global.__console_traceback);
    scroll = clamp(scroll, 0, max(0, _length - min_scroll_requirement));
};

__disable_fullview = function()
{
    fullview = false;
    scroll_hover_active = false;
    scroll = 0;
    
    if (instance_exists(fullview_gui_blocker))
    {
        instance_destroy(fullview_gui_blocker);
        fullview_gui_blocker = -4;
    }
};

__draw_cursor = function(arg0, arg1, arg2)
{
    if ((cursor_blink % 60) > 30)
        exit;
    
    var _char = string_char_at(input.contents, input.cursor_position);
    var _isspace = string_length(string_trim(_char)) == 0;
    
    if (!_isspace)
        arg0 -= (5 * arg2);
    
    draw_text_transformed(arg0, arg1, _isspace ? "_" : "|", arg2, arg2, 0);
};

__change_mode = function(arg0)
{
    command_history = command_history_cmd;
    execution_mode = arg0;
    return true;
};

autocomplete_object_hint_list = [];
autocomplete_object_hints = {};
autocomplete_hint_prepend = undefined;
bottom_panel_offset = 0;
scroll_panel_fill = 0;
command_keys = scr_console_command_registery_get("#KEYS");
command_keys_count = array_length(command_keys);
command_autocomplete_hints = undefined;
command_autocomplete_message = undefined;
command_autocomplete_active = false;
command_autocomplete_index = -1;
command_autocomplete_cursor_last = -1;
command_autocomplete_parameter_last = -1;
command_autocomplete_info = undefined;
command_autocomplete_index_shift = 0;
command_autocomplete_suppress = false;

__command_autocomplete_reset = function()
{
    command_autocomplete_active = false;
    command_autocomplete_parameter_last = -1;
    command_autocomplete_message = undefined;
    command_autocomplete_hints = undefined;
    command_autocomplete_index = -1;
    command_autocomplete_index_shift = 0;
};

command_history = [];
command_history_cmd = [];
command_history_lua = [];
command_history_gml = [];
command_history_index = 0;
command_history_buffer = undefined;
command_history_mode = false;
command_history_autocompl = [];
command_history_suppress = false;

__history_save = function(arg0, arg1)
{
    var _search = string_lower(arg0);
    var _size = array_length(command_history);
    
    for (var i = 0; i < _size; i++)
    {
        if (string_lower(command_history[i]) == _search)
        {
            var _index = i--;
            array_delete(command_history, _index, 1);
            array_delete(command_history_autocompl, _index, 1);
            _size--;
            break;
        }
    }
    
    array_insert(command_history, 0, arg0);
    
    if (array_length(command_history) >= 50)
        array_delete(command_history, 50, 1);
    
    array_insert(command_history_autocompl, 0, arg1);
    
    if (array_length(command_history_autocompl) >= 50)
        array_delete(command_history_autocompl, 50, 1);
};

white = 16777215;
red = make_color_rgb(194, 0, 0);
green = make_color_rgb(89, 219, 76);
gray = make_color_rgb(150, 150, 150);

ErrSyntax = function(arg0)
{
    print_set_style(UnknownEnum.Value_16777471);
    print("Syntax Error:", arg0);
    return true;
};

ErrInsufficientArgs = function(arg0, arg1 = 0)
{
    print_set_style(UnknownEnum.Value_16777471);
    
    if (is_array(arg1))
        arg1 = array_length(arg1);
    
    if (is_numeric(arg0))
        print(string("Insufficient number of arguments: required {0}, but provided only {1}", arg0, arg1));
    else
        print("Insufficient number of arguments");
    
    return true;
};

ErrPlain = function(arg0, arg1)
{
    print_set_style(UnknownEnum.Value_16777471);
    print("Error:", arg0);
    return true;
};

__parse_command_name = function(arg0, arg1 = false)
{
    arg0 = string_trim_start(string(arg0));
    
    if (string_length(arg0) == 0)
        return undefined;
    
    var _endpos = string_pos(" ", arg0);
    
    if (_endpos == 0)
        _endpos = string_length(arg0) + 1;
    else if (arg1)
        return undefined;
    
    var _command = string_copy(arg0, 1, _endpos - 1);
    
    if (string_length(_command) == 0)
        return undefined;
    
    return _command;
};

__parse_command_args = function(arg0)
{
    var _current = arg0;
    var _tokens = [];
    
    while (string_length(_current) > 0)
    {
        _current = string_trim_start(_current);
        var _endpos = string_pos(" ", _current);
        var _startpos = 1;
        
        if (_endpos == 0)
            _endpos = string_length(_current) + 1;
        
        if (string_char_at(_current, 1) == "\"")
        {
            var _index = 1;
            var _closing = string_char_at(_current, _index);
            var _closed = false;
            
            while (++_index <= string_length(_current))
            {
                var _c = string_char_at(_current, _index);
                
                if (_c == "\\")
                {
                    _index++;
                    continue;
                }
                else if (_c == _closing)
                {
                    _closed = true;
                    break;
                }
            }
            
            if (!_closed)
            {
                ErrSyntax("Unclosed `" + _closing + "`");
                return undefined;
            }
            
            array_push(_tokens, string_copy(_current, _startpos + 1, _index - 2));
            _current = string_delete(_current, _startpos, _index);
            continue;
        }
        
        array_push(_tokens, scr_string_try_parse_const(string_copy(_current, _startpos, _endpos - 1)));
        _current = string_delete(_current, 1, _endpos - 1);
    }
    
    if (array_length(_tokens) < 1)
        return undefined;
    
    array_delete(_tokens, 0, 1);
    return _tokens;
};

__command_process_raw = function(arg0)
{
    return true;
};

__command_process = function(arg0)
{
    if (is_array(arg0))
        return __command_process_raw(arg0);
    else
        assert(is_string(arg0), "Expected a string, got {0}", typeof(arg0));
    
    try
    {
        var _trimmed = string_trim(arg0);
        
        if (string_starts_with(_trimmed, "[") && string_ends_with(_trimmed, "]"))
        {
            var _array = json_parse(arg0);
            
            if (is_array(_array))
                return __command_process_raw(_array);
        }
    }
    catch (e)
    {
        print_exception(e);
    }
    
    return __command_process_raw(arg0);
};

__command_print_usage = function(arg0, arg1)
{
    var _cmd = scr_console_command_registery_get(arg0);
    
    if (!is_struct(_cmd))
    {
        print_set_style(UnknownEnum.Value_38817872);
        print("Unknown command `" + string(arg0) + "`");
        exit;
    }
    
    _cmd.print_usage();
    _cmd.print_help(arg1);
};

command_shortcut_list = [];
command_shortcut_surface = -1;
command_shortcut_panel_start = 0;
command_shortcut_panel_end = 0;
command_shortcut_height = 600;
command_shortcut_scroll = 0;

AddShortcut = function(arg0, arg1, arg2 = false)
{
    var _struct = 
    {
        name: arg0,
        command: arg1,
        silent: arg2,
        custom: false
    };
    array_push(command_shortcut_list, _struct);
    return _struct;
};

__load_custom_shortcuts = function()
{
    static __errscriptsyntax = function(arg0, arg1 = "unknown")
    {
        print_set_style(UnknownEnum.Value_16777471);
        print("Script Syntax Error:", arg0, "near line", arg1);
        print_reset_style();
    };
    
    if (file_exists("shortcuts.txt"))
    {
        var _file = file_text_open_read("shortcuts.txt");
        
        for (var _line = 1; !file_text_eof(_file); _line++)
        {
            var _str = string_trim(file_text_read_string(_file));
            var _command_lines = [];
            
            if (string_ends_with(_str, "\\"))
            {
                _str = string_delete(_str, string_length(_str), 1);
                
                while (!file_text_eof(_file))
                {
                    file_text_readln(_file);
                    var _cmd = string_trim(file_text_read_string(_file));
                    
                    if (string_ends_with(_cmd, "\\"))
                    {
                        _cmd = string_delete(_cmd, string_length(_cmd), 1);
                        array_push(_command_lines, _cmd);
                        continue;
                    }
                    
                    array_push(_command_lines, _cmd);
                    break;
                }
                
                print("final:", _str, _command_lines);
            }
            
            if (string_length(_str) && !string_starts_with(_str, "#"))
            {
                var _equalssign = string_pos("=", _str);
                
                if (_equalssign == 0)
                    __errscriptsyntax("Missing `=` in custom shortcut definition", _line);
                
                var _name = string_trim_end(string_copy(_str, 1, _equalssign - 1));
                var _body = _command_lines;
                
                if (array_length(_body) == 0)
                    array_push(_body, string_trim(string_copy(_str, _equalssign + 1, string_length(_str))));
                
                with (AddShortcut(_name, _body))
                    custom = true;
            }
            
            file_text_readln(_file);
        }
        
        file_text_close(_file);
    }
    else
    {
    }
};

__reload_shortcuts = function()
{
    command_shortcut_scroll = 0;
    command_shortcut_list = [];
    event_user(1);
};

self.__reload_shortcuts();
__autocomplete_group_current_name = undefined;
__autocomplete_group_current_list = undefined;
autocomplete_groups = {};

GroupBegin = function(arg0)
{
    if (__autocomplete_group_current_list != undefined)
        GroupEnd();
    
    __autocomplete_group_current_name = arg0;
    __autocomplete_group_current_list = [];
};

GroupEnd = function()
{
    if (is_string(__autocomplete_group_current_name))
        variable_struct_set(autocomplete_groups, __autocomplete_group_current_name, __autocomplete_group_current_list);
    
    array_sort(__autocomplete_group_current_list, function(arg0, arg1)
    {
        if (arg0.name > arg1.name)
        {
            return 1;
        }
        else
        {
            if (arg0.name == arg1.name)
                return 0;
            
            return -1;
        }
    });
    __autocomplete_group_current_list = undefined;
    __autocomplete_group_current_name = undefined;
};

GroupGet = function(arg0)
{
    if (is_string(arg0))
        return variable_struct_get(autocomplete_groups, arg0);
    
    return undefined;
};

AddHint = function(arg0, arg1 = arg0, arg2 = undefined, arg3 = 0, arg4 = false)
{
    var _hint = new ConsoleAutoHint(arg0, arg1, arg2, arg3);
    array_push(__autocomplete_group_current_list, _hint);
    
    if (arg4 && is_string(arg1) && arg1 != arg0)
    {
        var _sub = new ConsoleAutoHint(arg1, arg1);
        _sub.parent_hint = _hint;
        array_push(__autocomplete_group_current_list, _sub);
    }
};

AddHintString = function()
{
    var _list = __autocomplete_group_current_list;
    
    for (var i = 0; i < argument_count; i++)
        array_push(_list, new ConsoleAutoHint(argument[i]));
};

AddObjectHint = function(arg0)
{
    var _sprite = object_get_sprite(arg0);
    var _name = object_get_name(arg0);
    
    if (!sprite_exists(_sprite))
        _sprite = 16926;
    
    var _hint = new ConsoleAutoHint(_name, _name, _sprite, 0);
    array_push(__autocomplete_group_current_list, _hint);
};

__create_default_hints = function()
{
    var _count = array_length(command_keys);
    GroupBegin("console_commands");
    var i = _count - 1;
    
    while (i >= 0)
    {
        AddHint(command_keys[i]);
        i--;
    }
    
    GroupEnd();
};

self.__create_default_hints();

enum UnknownEnum
{
    Value_0,
    Value_16777471 = 16777471,
    Value_38817872 = 38817872
}
