event_inherited();
impulse_effect_id = scr_onUnitEffectDestroy(impulse_effect_id);
audio_stop_sound(buff_snd);

if (target_is_visible)
{
    with (o_player)
        turn_available = true;
}
