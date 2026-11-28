function scr_audio_hit_find()
{
    var _sound_list = argument[0];
    
    if (ds_exists(_sound_list, ds_type_list))
    {
        var _sound_list_size = ds_list_size(_sound_list);
        
        if (_sound_list_size > 0)
            return ds_list_find_value(_sound_list, irandom(_sound_list_size - 1));
    }
    
    return -4;
}
