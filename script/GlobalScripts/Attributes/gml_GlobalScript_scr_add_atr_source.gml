function scr_add_atr_source(arg0, arg1, arg2, arg3)
{
    if (arg1 != 0)
    {
        if (__is_undefined(arg3))
            arg3 = scr_actionsLogGetName(id);
        
        if (arg2 == 0)
            arg2 = -4;
        
        if (instance_exists(o_player))
            ds_list_add(o_player.buffer_buff_list, arg0, arg1, arg2, arg3);
    }
}
