function scr_projectile_have_barriers(arg0, arg1, arg2, arg3)
{
    if (object_index == o_npc_guard_brynn_arbalester)
        return false;
    
    return scr_raycast_mod(arg0 div 26, arg1 div 26, arg2 div 26, arg3 div 26, raycast_callback_LOS, 3);
}
