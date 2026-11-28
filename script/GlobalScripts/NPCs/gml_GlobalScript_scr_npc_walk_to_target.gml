function scr_npc_walk_to_target(arg0, arg1 = false)
{
    scr_npc_set_target(arg0);
    
    if (instance_exists(arg0))
        target = instance_find(arg0, 0);
    
    state = "idle";
    scr_update_FSM_NPC();
    state = "move_to_work";
    event_user(0);
    
    if (arg1)
    {
        if (instance_exists(target_array[0]))
            scr_enemy_priority_path_target(target_array[0].x, target_array[0].y);
    }
}
