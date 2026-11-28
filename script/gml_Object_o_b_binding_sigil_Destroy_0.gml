event_inherited();
sigil_target_effect_id = scr_onUnitEffectDestroy(sigil_target_effect_id);
sigil_caster_effect_id = scr_onUnitEffectDestroy(sigil_caster_effect_id);
audio_stop_sound(sigil_loop);
