global.show_debug_message_enabled = false;
global.show_debug_message_enabled_init = global.show_debug_message_enabled;

function __show_debug_message()
{
    if (global.show_debug_message_enabled)
    {
        var _value = argument[0];
        
        if (argument_count > 1 && is_string(_value))
        {
            for (var _i = 1; _i < argument_count; _i++)
                _value = string_replace(_value, "{" + string(_i - 1) + "}", string(argument[_i]));
        }
        
        show_debug_message(_value);
    }
}
