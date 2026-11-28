var _voiceSound = scr_audio_find_free_array(irandom(voiceSoundsArrayLength - 1), voiceSoundsArray);

if (_voiceSound != -4)
{
    var _voiceSoundPitch = random_range(0.9, 1.1);
    snd_voice = scr_audio_play_at(_voiceSound);
    audio_sound_pitch(snd_voice, _voiceSoundPitch);
    audio_sound_gain(snd_voice, 1 - random(0.2), 0);
}
