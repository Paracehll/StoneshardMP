event_inherited();

with (o_player)
    scr_hunger_change(-0.1);

audio_play_sound(choose(snd_gui_eat_food, snd_gui_eat_food_2), 3, 0);
