event_inherited();

with (target)
{
    ds_map_add(other.data, "Shock_Resistance", -25);
    ds_map_add(other.data, "Knockback_Resistance", -15);
    ds_map_add(other.data, "Stun_Resistance", -10);
    ds_map_add(other.data, "Cooldown_Reduction", 20);
    other.buff_snd = scr_audio_play_at_loop(2255);
}

impulse_effect_id = scr_onUnitEffectCreate(target, 3309, -301, 0, 0, true);
