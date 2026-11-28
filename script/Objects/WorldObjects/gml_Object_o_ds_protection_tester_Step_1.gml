if (global.ds_map_clone_tracker_count_fails == 0 && global.ds_map_clone_tracker_count_resets == 0)
    exit;

var _pressed = keyboard_check(vk_control) && keyboard_check(ord("D")) && keyboard_check(ord("S")) && keyboard_check(ord("T"));

if (wasPressed)
{
    if (!_pressed)
        wasPressed = false;
}
else if (_pressed)
{
    var _rootMap = __dsDebuggerMapCreate();
    ds_map_add_map(_rootMap, "map", __dsDebuggerMapCreate());
    ds_map_add_list(_rootMap, "list", __dsDebuggerListCreate());
    
    for (var _i = 0; _i < 10; _i++)
    {
        ds_map_add(ds_map_find_value(_rootMap, "map"), string(_i), _i);
        ds_list_add(ds_map_find_value(_rootMap, "list"), _i);
    }
    
    var _attempts = 100;
    var _failsDebugger = 0;
    var _failsNative = 0;
    
    repeat (_attempts)
    {
        var _cloneMapString = json_encode(_rootMap);
        var _cloneMapDebugger = __dsDebuggerJsonDecode(_cloneMapString);
        var _cloneMapNative = json_decode(_cloneMapString);
        
        if (__is_undefined(_cloneMapDebugger) || _cloneMapDebugger == -1 || !ds_exists(_cloneMapDebugger, ds_type_map))
            _failsDebugger++;
        else
            _cloneMapDebugger = __dsDebuggerMapDestroy(_cloneMapDebugger);
        
        if (__is_undefined(_cloneMapNative) || _cloneMapNative == -1 || !ds_exists(_cloneMapNative, ds_type_map))
            _failsNative++;
        else
            _cloneMapNative = __dsDebuggerMapDestroy(_cloneMapNative);
    }
    
    var _message = "";
    _message += "IMPORTANT:\n\n";
    _message += "0. Go to disk with Windows (possibly C) -> Users -> YOUR_USERNAME -> AppData -> Local -> StoneShard\n";
    _message += "1. Find file \"ds_map_clone_debug.txt\" and send it in topic too\n\n";
    _message += ("ds_map_clone test " + ((_failsDebugger > 0 || _failsNative > 0) ? "FAILED" : "PASSED") + " ");
    _message += "(";
    _message += ("debugger " + string(_failsDebugger) + "/" + string(_attempts) + ", ");
    _message += ("native " + string(_failsNative) + "/" + string(_attempts));
    _message += ")\n\n";
    _message += ("Content (id " + string(_rootMap) + ", " + "exists " + string(ds_exists(_rootMap, ds_type_map)) + "):" + "\n");
    _message += json_encode(_rootMap);
    scr_fileSave(working_directory, "ds_map_clone_debug.txt", global.ds_map_clone_tracker_string);
    show_error_message("DS PROTECTION TESTER", _message);
    _rootMap = __dsDebuggerMapDestroy(_rootMap);
    wasPressed = true;
}
