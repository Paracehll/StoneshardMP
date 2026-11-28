function instance_destroy_enemy_not_execute(arg0 = false, arg1 = true)
{
    is_full_destroy = false;
    is_corpse_spawn = arg0;
    
    if (object_is_ancestor(object_index, o_NPC))
    {
        var _target = scr_npc_get_nearest_target();
        
        if (instance_exists(_target) && _target.is_teleport)
            scr_npc_teleport_to_move(_target);
    }
    
    if (arg1)
        instance_destroy(id);
    else
        HP = 0;
}
