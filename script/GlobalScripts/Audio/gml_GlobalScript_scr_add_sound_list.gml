function scr_add_sound_list(arg0, arg1, arg2)
{
    ds_list_add(arg0, arg1);
    var _audio_name = audio_get_name(arg1);
    _audio_name = scr_string_end_cut(_audio_name, 1);
    
    for (var i = 1; i < arg2; i++)
        ds_list_add(arg0, __asset_get_index(_audio_name + string(i + 1)));
}
