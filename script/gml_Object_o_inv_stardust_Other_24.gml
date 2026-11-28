event_inherited();

with (o_player)
{
    audio_play_sound(snd_powder_use, 4, 0);
    
    if (scr_chance_value(50 - (0.75 * scr_atr("Sanity"))))
        scr_effect_create(5955, irandom_range(45, 90));
    else
        scr_effect_create(6137, random_range(180, 480));
}
