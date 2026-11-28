duration--;

if (duration == 0)
{
    sprite_index = death_sprite;
    
    if (death_sprite == 3023)
        scr_audio_play_at(scr_audio_play_at(choose(539, 107, 181)));
    else
        scr_audio_play_at(choose(1773, 1774, 1775));
    
    if (!scr_isInFog(x, y, false))
    {
        with (o_player)
            lock_movement = true;
    }
    
    if (!is_play)
        alarm[0] = room_speed / 10;
    
    is_play = true;
}
