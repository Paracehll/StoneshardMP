function scr_npc_lines_masters_complete()
{
    var _name = object_get_name(object_get_parent(object_index));
    
    with (owner)
        scr_dialogue_complete(_name, 1);
}

function scr_npc_lines_masters_uncomplete()
{
    var _name = object_get_name(object_get_parent(object_index));
    
    with (owner)
    {
        if (!scr_dialogue_complete(_name))
            return true;
    }
    
    return false;
}

function scr_npc_lines_masters_check_complete()
{
    var _name = object_get_name(object_get_parent(object_index));
    
    with (owner)
    {
        if (scr_dialogue_complete(_name))
            return true;
    }
    
    return false;
}
