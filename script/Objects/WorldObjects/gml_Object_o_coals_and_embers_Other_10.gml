if (instance_exists(owner))
{
    Fire_Damage = 9;
    Unholy_Damage = 3;
}

event_inherited();

if (scr_water_filter(x, y, x, y))
{
    with (instance_create_depth(x, y, 0, o_coals_and_embers_tile))
    {
        owner = other.owner;
        name = other.name;
        
        if (!audio_is_playing(snd_skill_coals_and_embers_hit))
            scr_audio_play_at(2490);
    }
}
