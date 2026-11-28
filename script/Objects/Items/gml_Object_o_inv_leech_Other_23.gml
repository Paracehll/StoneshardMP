event_inherited();

with (o_player)
{
    scr_hunger_change(-0.1);
    scr_psy_change("MoraleSituational", -3);
}

audio_play_sound(choose(snd_gui_eat_food, snd_gui_eat_food_2), 3, 0);
