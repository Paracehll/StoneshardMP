if (!audio_is_playing(main_sound))
{
    audio_play_sound(main_sound, 2, 1);
    audio_sound_gain(main_sound, 0, 0);
    audio_sound_gain(main_sound, 1, 1000);
}

if (!audio_is_playing(ambience_sound))
    amb_snd = audio_play_sound(ambience_sound, 2, 1);

audio_sound_set_track_position(main_sound, random(audio_sound_length(main_sound)));
var ambience_gain = 0;
var amb_start_gain = 30;
var npc_count = 0;

with (o_NPC)
{
    if (state == "work" || state == "move_to_work")
        npc_count++;
}

ambience_gain = npc_count * 10;

if (npc_count <= 3)
{
    ambience_gain = 0;
    amb_start_gain = 10;
}

if (amb_snd != -4)
    audio_sound_gain(amb_snd, amb_start_gain + ambience_gain, 1000);

alarm[0] = room_speed / 2;
