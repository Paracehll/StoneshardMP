event_inherited();

with (o_player)
{
    if (scr_chance_value(25 - (0.2 * scr_atr("Sanity"))))
        scr_effect_create(choose(5955, 5925), random_range(15, 30));
}

audio_play_sound(snd_gui_eat_food, 3, 0);
