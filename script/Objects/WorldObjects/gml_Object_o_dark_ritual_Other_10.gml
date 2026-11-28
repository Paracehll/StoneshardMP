if (!disable)
{
    if (!audio_is_playing(snd_healing_salve))
        audio_play_sound(snd_healing_salve, 2, 0);
    
    with (scr_skill_create_impact(target.x, target.y, 144))
    {
        angle = other.angle;
        blend = 32768;
    }
    
    with (target)
    {
        if (object_is_ancestor(object_index, o_Undead))
        {
            bmax_hp += ((2 * Magic_Power) / 100);
            HP = min(max_hp, HP + ((50 * Magic_Power) / 100));
            scr_atr_calc(id);
        }
    }
}
