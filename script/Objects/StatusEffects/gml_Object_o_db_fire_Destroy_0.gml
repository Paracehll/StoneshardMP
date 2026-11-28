event_inherited();

with (target)
    light_is_active = false;

effect_id = scr_onUnitEffectDestroy(effect_id);
