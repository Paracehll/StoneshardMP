function scr_console_clear_help()
{
    return [["clear", green], ["Очищает всю историю команд в консоли.", gray]];
}

function scr_console_clear()
{
    var _comandName = argument[0];
    
    if (_comandName[0] != "")
    {
        scr_console_output_list("invalid argument number", red);
        exit;
    }
    else
    {
        __dsDebuggerListClear(output_list);
    }
}
