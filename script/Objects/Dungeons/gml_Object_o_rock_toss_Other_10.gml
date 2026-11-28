scr_damage_init();

if (instance_exists(owner) && instance_exists(target))
{
    if (target != main_owner)
    {
        var _dist = scr_tile_distance(target, owner);
        Blunt_Damage = 60 * (1 + (0.1 * _dist));
        event_inherited();
        
        if (!disable && !audio_is_playing(snd_troll_boss_rock_toss_3))
            scr_audio_play_at(2117, 780);
    }
}
