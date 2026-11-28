event_inherited();

if (is_player(target))
{
    with (instance_create_depth(-50, -50, 0, o_vignette_effect))
        owner = other.id;
    
    if (!audio_is_playing(snd_bad_trip_loop) && !audio_is_playing(snd_powder_use_aftermath_loop))
        snd_loop = audio_play_sound(snd_powder_use_aftermath_loop, 4, 1);
    
    if (!is_load)
    {
        if (scr_atr("classKey") == "Reaver")
            scr_random_speech("debuffAftermath_Jorgrim");
        else
            scr_random_speech("debuffAftermath");
        
        scr_psy_change("MoraleSituational", -3, "db_drugs");
        
        if (instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
            duration -= math_round(duration * 0.5);
    }
}
else if (!is_load)
{
    if (scr_chance_value(20))
        scr_loot(choose(3510, 3096, 685), target.x, target.y, 100);
}
