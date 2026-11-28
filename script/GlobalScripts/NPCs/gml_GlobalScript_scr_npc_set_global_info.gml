function scr_npc_set_global_info(arg0, arg1, arg2 = -4)
{
    if (arg2 == -4)
        arg2 = scr_npc_get_global_data();
    
    if (arg2 != -4)
        ds_map_replace(arg2, arg0, arg1);
}
