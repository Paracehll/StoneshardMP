if (is_mysterious_place || is_quest_place)
    stop_music = true;

previous_village = is_village;

if (music_fading)
{
    audio_group_set_gain(1, 0, 2100);
    audio_group_set_gain(3, 0, 2100);
}

audio_group_stop_all(4);
place_type = "";
is_deactivated = true;
