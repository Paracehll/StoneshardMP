function scr_console_devinfo_parse_flag(arg0)
{
    switch (arg0)
    {
        case "health":
            return UnknownEnum.Value_1;
        
        case "damage":
            return UnknownEnum.Value_2;
        
        case "globalmap":
            return UnknownEnum.Value_4;
        
        case "time":
            return UnknownEnum.Value_8;
        
        case "technical":
            return UnknownEnum.Value_16;
        
        case "psyche":
            return UnknownEnum.Value_32;
        
        case "dialogue":
            return UnknownEnum.Value_64;
        
        case "containers":
            return UnknownEnum.Value_128;
        
        case "perks":
            return UnknownEnum.Value_256;
        
        case "full":
            return UnknownEnum.Value_511;
        
        case "default":
            return UnknownEnum.Value_91;
    }
    
    return undefined;
}

function scr_console_devinfo()
{
}

function scr_console_devinfo_autocompletion(arg0, arg1, arg2, arg3)
{
    var _hints = [];
    var _count = array_length(arg0);
    
    for (var i = 0; i < _count; i++)
    {
        var _item = arg0[i];
        var _flag = scr_console_devinfo_parse_flag(_item.name_lower);
        
        if (is_numeric(_flag) && (global.__devinfo_features & _flag) == _flag)
            array_push(_hints, new ConsoleAutoHint("-" + _item.name));
        else
            array_push(_hints, _item);
    }
    
    return _hints;
}

function scr_debug_text_begin(arg0, arg1, arg2 = 2, arg3 = 0, arg4 = display_get_gui_height())
{
}

function scr_debug_text_feature(arg0, arg1 = undefined, arg2 = 0, arg3 = 0)
{
}

function scr_debug_text()
{
}

function scr_debug_text_ext()
{
}

function scr_devinfo_new_column()
{
}

function scr_debug_text_fit_lines(arg0)
{
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_4 = 4,
    Value_8 = 8,
    Value_16 = 16,
    Value_32 = 32,
    Value_64 = 64,
    Value_91 = 91,
    Value_128 = 128,
    Value_256 = 256,
    Value_511 = 511
}
