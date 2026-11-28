event_inherited();

if (is_player(target))
{
    with (instance_create_depth(-25, -25, 0, o_focus_effect))
        owner = other.id;
    
    if (!audio_is_playing(snd_bad_trip_loop) && !audio_is_playing(snd_powder_use_loop))
        snd_loop = audio_play_sound(snd_powder_use_loop, 4, 1);
}
else if (!is_load)
{
    if (scr_chance_value(20))
        scr_loot(choose(3510, 3096, 685), target.x, target.y, 100);
}
