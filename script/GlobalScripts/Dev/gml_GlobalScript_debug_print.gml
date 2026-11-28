function debug_print()
{
}

function scr_debug_get_stacktrace(arg0, arg1 = -1)
{
    var _callstack = array_filter(debug_get_callstack(arg0), function(arg0)
    {
        if (!is_string(arg0) || string_starts_with(arg0, "gml_Script_vm") || string_starts_with(arg0, "gml_Script_anon_gml_thread_gml_GlobalScript_GMLive") || string_starts_with(arg0, "gml_Script_anon_gml_program_gml_GlobalScript_GMLive"))
            return false;
        
        return true;
    });
    
    if (arg1 >= 0)
        return array_try_get(_callstack, arg1);
    
    return _callstack;
}

function print_stacktrace()
{
    var _stacktrace = scr_debug_get_stacktrace(99);
    var _stacktrace_string = string_join_ext("\n\t", _stacktrace);
    print("Stacktrace:\n\t" + _stacktrace_string);
}

function print_exception(arg0)
{
    var _stacktrace = arg0.stacktrace;
    var _stacktrace_string = "\n\t" + string_join_ext("\n\t", _stacktrace);
    print_set_style(UnknownEnum.Value_16777471);
    print("STACKTRACE:\n" + _stacktrace_string);
    print(arg0.longMessage);
    print_reset_style();
}

enum UnknownEnum
{
    Value_16777471 = 16777471
}
