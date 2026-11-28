event_inherited();
aetherShieldAnimationBG = scr_onUnitEffectDestroy(aetherShieldAnimationBG);
aetherShieldAnimation = scr_onUnitEffectDestroy(aetherShieldAnimation);
aetherShieldAnimationLighting = scr_onUnitEffectDestroy(aetherShieldAnimationLighting);

with (target)
    scr_audio_play_at(1577);

audio_stop_sound(buff_snd);
