event_inherited();

if (instance_exists(owner) && instance_exists(target))
{
    scr_onUnitEffectSpritesUpdate(impulse_effect_id, 2162, 15827, -1);
    scr_onUnitEffectStateUpdate(impulse_effect_id, 1, true);
    scr_onUnitEffectSpritePlayOnce(impulse_effect_id, 452);
    
    with (target)
    {
        with (scr_animationCreate(x, y, 452, depth - 1, true, false))
            visible = false;
        
        if (audio_is_playing(snd_skill_impulse_appear))
            audio_stop_sound(snd_skill_impulse_appear);
        
        scr_audio_play_at(2172);
        other.target_is_visible = visible;
    }
    
    if (target_is_visible)
    {
        with (o_player)
            turn_available = false;
    }
    
    alarm[4] = 11;
}

first_turn = false;
