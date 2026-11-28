function scr_player_buff_buffer()
{
    __dsDebuggerMapClear(o_player.buffer_buff_data);
    __dsDebuggerListClear(o_player.buffer_buff_list);
    var _size = ds_list_size(buffs);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(buffs, i))
        {
            if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
                scr_buff_buffer_add(o_player.buffer_buff_data);
        }
    }
    
    with (o_Attitude)
    {
        if (is_activate && !on_panel)
        {
            if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
                scr_buff_buffer_add(o_player.buffer_buff_data);
        }
    }
    
    with (o_skill_passive)
    {
        if (is_open && is_player(owner))
        {
            if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
                scr_buff_buffer_add(o_player.buffer_buff_data);
        }
    }
    
    with (o_perks)
    {
        if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
            scr_buff_buffer_add(o_player.buffer_buff_data);
    }
    
    with (o_inv_tanat_skull)
    {
        execute();
        
        if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
            scr_buff_buffer_add(o_player.buffer_buff_data);
    }
    
    with (o_player)
        buffer_buff_data_size = ds_map_size(buffer_buff_data);
}
