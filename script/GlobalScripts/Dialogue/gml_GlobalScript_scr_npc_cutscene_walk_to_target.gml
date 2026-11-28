function scr_npc_cutscene_walk_to_target(arg0, arg1, arg2 = undefined)
{
    with (instance_create_depth(0, 0, 0, o_npc_walk_controller))
    {
        owner = arg0;
        target = arg1;
        
        if (is_method(arg2) || (is_numeric(arg2) && script_exists(arg2)))
            completion_callback = arg2;
        
        return id;
    }
    
    return -4;
}
