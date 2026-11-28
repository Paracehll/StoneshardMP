event_inherited();

with (target)
{
    var _is_peregoric = scr_instance_exists_in_list(6136);
    var _reduce_value = _is_peregoric ? 0.5 : 1;
    ds_map_replace(other.data, "FMB", 25 * _reduce_value);
    ds_map_add(other.data, "Miscast_Chance", 100 * _reduce_value);
    ds_map_replace(other.data, "Hit_Chance", -25 * _reduce_value);
    ds_map_add(other.data, "Swimming_Cost", 15 * _reduce_value);
    scr_restore_mp(id, -10 * _reduce_value);
    
    if (!object_is_ancestor(object_index, o_NPC) || !is_neutral)
        diss += 200;
    
    if (!audio_is_playing(cough_snd))
    {
        if (ds_list_size(cought_list) > 0)
        {
            var _snd = scr_random_snd_list(cought_list);
            cough_snd = scr_audio_play_at(_snd);
            scr_random_speech("cough", string_to_real(ds_map_find_value(global.speech_chance, "cough")), id);
        }
    }
}
