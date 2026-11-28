event_inherited();

with (o_player)
{
    if (scr_chance_value(25 + scr_atr("Intoxication")))
        scr_effect_create(6107, 12);
}

audio_play_sound(snd_gui_eat_food, 3, 0);
