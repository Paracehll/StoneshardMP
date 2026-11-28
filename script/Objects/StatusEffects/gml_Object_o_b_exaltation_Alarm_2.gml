event_inherited();

if (!is_load)
{
    with (target)
    {
        scr_enemy_toggle_flight(true);
        
        if (sprite_index == flying_sprite)
            idle_sound = scr_audio_play_at(choose(187, 558, 2484, 557, 2297, 1088, 676, 694));
    }
}
