function scr_quest_get_active(arg0)
{
    return scr_quest_get_started(arg0) && !scr_quest_get_complete(arg0);
}

function scr_quest_get_active_by_group(arg0)
{
    var _members = scr_quest_definition_group_get_members(arg0);
    
    if (__is_undefined(_members))
        return undefined;
    
    var _count = array_length(_members);
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _member = _members[i];
        
        if (scr_quest_get_active(_member))
            return _member;
        
        i--;
    }
    
    return undefined;
}
