function scr_npc_delete_global_info(arg0, arg1 = -4)
{
    if (arg1 == -4)
        arg1 = scr_npc_get_global_data(id_name, village_xy[0], village_xy[1]);
    
    if (arg1 != -4)
        ds_map_delete(arg1, arg0);
}
