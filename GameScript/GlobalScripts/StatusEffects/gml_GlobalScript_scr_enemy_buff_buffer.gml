function scr_enemy_buff_buffer()
{
    __dsDebuggerMapClear(buffer_buff_data);
    var _size = ds_list_size(buffs);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(buffs, i))
        {
            if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
                scr_buff_buffer_add(other.buffer_buff_data, false);
        }
    }
    
    _size = ds_list_size(pass_skill);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(pass_skill, i))
        {
            if (ds_exists(data, ds_type_map) && ds_map_size(data) > 0)
                scr_buff_buffer_add(other.buffer_buff_data, false);
        }
    }
    
    buffer_buff_data_size = ds_map_size(buffer_buff_data);
}
