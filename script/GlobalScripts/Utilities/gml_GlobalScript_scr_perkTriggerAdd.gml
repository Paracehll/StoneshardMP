global.__perk_trigger_presence = array_create(UnknownEnum.Value_21);

function scr_perkTriggerAdd(arg0, arg1)
{
    assert(object_is_ancestor(object_index, o_perks));
    
    if (!scr_array_contains(trigger_list, arg0))
    {
        array_push(trigger_list, arg0);
        array_push(trigger_callbacks, arg1);
        global.__perk_trigger_presence[arg0] = true;
    }
}

function scr_perkTriggerPresenceUpdate()
{
    array_map_ext(global.__perk_trigger_presence, function()
    {
        return 0;
    });
    
    with (o_perks)
    {
        var _trigger_list = trigger_list;
        var _trigger_count = array_length(trigger_list);
        
        for (var i = 0; i < _trigger_count; i++)
            global.__perk_trigger_presence[_trigger_list[i]] = true;
    }
}

function scr_perkTriggerIsPresent(arg0)
{
    if (arg0 >= 0 && arg0 < UnknownEnum.Value_21)
        return global.__perk_trigger_presence[arg0];
    
    return false;
}

function scr_perkAddDebugTextTrigger(arg0)
{
}

enum UnknownEnum
{
    Value_21 = 21
}
