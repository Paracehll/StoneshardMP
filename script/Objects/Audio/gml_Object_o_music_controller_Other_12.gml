if (!audio_is_playing(snd_prologue_boss_battle))
{
    battle_music = audio_play_sound(snd_prologue_boss_battle, 2, 1);
    audio_sound_gain(battle_music, 0, 0);
    audio_sound_gain(battle_music, 1, 3000);
}
