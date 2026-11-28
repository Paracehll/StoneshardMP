event_inherited();
image_speed = 1;

if (!audio_is_playing(snd_stoneshard_loop))
{
    var _snd = scr_audio_play_at_loop(1143);
    audio_sound_gain(_snd, 0, 0);
    audio_sound_gain(_snd, global.gain_sfx, 5000);
}
