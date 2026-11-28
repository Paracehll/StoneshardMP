with (owner)
{
    if (!other.is_load)
    {
        scr_guiAnimation_ext(x, y, 1191, 1, 1);
        scr_audio_play_at(2088);
        
        if (!is_player())
        {
            var _percent_hp = scr_percent_hp(0.25);
            var _current_kd = scr_get_value_Dmap("Deflect", "KD");
            scr_set_kd("Deflect", "KD", max(0, _current_kd - _percent_hp));
        }
    }
    
    stats_is_change = true;
}

event_user(5);
