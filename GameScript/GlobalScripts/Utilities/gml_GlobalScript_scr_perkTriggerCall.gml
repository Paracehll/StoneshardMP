global.__g_perk_trigger_break_on_return = false;

function scr_perkTriggerCall()
{
    var _result = undefined;
    var _args;
    
    if (argument_count > 0)
    {
        _args = array_create(argument_count - 1);
        var i = argument_count - 1;
        
        while (i >= 1)
        {
            _args[i - 1] = argument[i];
            i--;
        }
    }
    else
    {
        _args = [];
    }
    
    with (o_perks)
    {
        var _index = scr_array_get_index(trigger_list, argument[0]);
        
        if (_index == -1)
            continue;
        
        if (array_length(trigger_callbacks) <= _index)
            continue;
        
        var _function = trigger_callbacks[_index];
        
        if (is_numeric(_function) && script_exists(_function))
        {
            _result = script_execute_ext(_function, _args);
            
            if (global.__g_perk_trigger_break_on_return)
                return _result;
        }
        
        if (is_method(_function))
        {
            with (method_get_self(_function))
            {
                var _script = method_get_index(_function);
                _result = script_execute_ext(_script, _args);
            }
            
            if (global.__g_perk_trigger_break_on_return)
                return _result;
        }
    }
}

function scr_perkTriggerCallValue()
{
    var _t = global.__g_perk_trigger_break_on_return;
    global.__g_perk_trigger_break_on_return = true;
    var _result;
    
    if (argument_count > 1)
    {
        var _args = array_create(argument_count);
        var i = argument_count - 1;
        
        while (i >= 0)
        {
            _args[i] = argument[i];
            i--;
        }
        
        _result = script_execute_ext(scr_perkTriggerCall, _args);
    }
    else
    {
        _result = scr_perkTriggerCall(argument[0]);
    }
    
    global.__g_perk_trigger_break_on_return = _t;
    return _result;
}
