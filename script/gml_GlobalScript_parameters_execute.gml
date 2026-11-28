function parameters_execute()
{
    var _parametersCount = parameter_count();
    
    for (var _i = 1; _i < _parametersCount; _i++)
    {
        var _parameter = parameter_string(_i);
        
        switch (_parameter)
        {
            case "-output":
            case "-debugoutput":
                global.show_debug_message_enabled = true;
                global.show_debug_message_enabled_init = true;
                break;
            
            case "-debugoverlay":
                __show_debug_overlay(true);
                break;
        }
    }
}
