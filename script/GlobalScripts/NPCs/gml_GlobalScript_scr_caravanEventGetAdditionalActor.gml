function scr_caravanEventGetAdditionalActor(arg0)
{
    var _additional_target = -4;
    var _additional_npc = -4;
    var _additional_npc_active = true;
    
    switch (arg0)
    {
        case "darrel_oldcaravan":
            _additional_target = 8949;
            _additional_npc = 7072;
            break;
        
        case "darrel_hired":
            _additional_target = 9468;
            _additional_npc = 7072;
            _additional_npc_active = false;
            break;
        
        case "leif_hired":
            _additional_target = 7894;
            _additional_npc = 7072;
            break;
    }
    
    if (!(_additional_target == -4 && _additional_npc == -4))
        return [_additional_target, _additional_npc, _additional_npc_active];
    
    return undefined;
}

function scr_caravanEventHasAdditionalActor(arg0)
{
    return is_array(scr_caravanEventGetAdditionalActor(arg0));
}

function scr_caravanEventIsActiveActor(arg0, arg1 = undefined)
{
    if (!instance_exists(arg0))
        return false;
    
    if (__is_undefined(arg1))
    {
        arg1 = scr_caravanEventDataGet("id");
        
        if (!is_string(arg1))
            return false;
    }
    
    if (scr_caravanEventDataGet("follower") == object_get_name(arg0.object_index))
        return true;
    
    var _actor = scr_caravanEventGetAdditionalActor(arg1);
    
    if (is_array(_actor) && instance_is(arg0, _actor[1]))
        return _actor[2];
    
    return false;
}
