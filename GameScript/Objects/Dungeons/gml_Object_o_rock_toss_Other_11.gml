target_exists = instance_exists(target);

if (target_exists)
{
    target_x = target.x;
    target_y = target.y;
}

with (owner)
{
    if (!audio_is_playing(snd_troll_boss_rock_toss_2))
        scr_audio_play_at(2116, 780);
    
    scr_skill_set_animation(8351, "rock throw");
}

alarm[1] = 7 / sprite_get_speed(8351);
