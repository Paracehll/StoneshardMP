event_inherited();
audio_play_sound(snd_gui_eat_food, 3, 0);
var _dur = irandom_range(5, 10);

with (o_db_bad_trip)
{
    if (is_player(target))
    {
        duration -= _dur;
        
        if (duration <= 0)
            instance_destroy();
    }
}

with (scr_effect_create(2314, 30))
    duration_change = -0.5;
