event_inherited();

if (!is_life && alarm_speech_count != -1 && state != "KO" && state != "transition")
{
    if (alarm_speech_count_repeat && is_first_speech)
    {
        is_first_speech = false;
        alarm[8] = alarm_speech_count_repeat - alarm_speech_count;
    }
    
    if (is_forcing_speech || !instance_exists(o_unit_text))
        scr_random_speech(animation_speech_key, animation_speech_chance, id, is_forcing_speech);
}
