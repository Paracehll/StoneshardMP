event_inherited();

if (scr_chance_value(intoxication_chance))
    scr_atr_incr("Intoxication", 1);

if (stage > 2)
{
    duration = 1200 * (1 + (scr_atr("Intoxication") * 0.01));
    scr_effect_create(602, duration, target, owner);
}

effect_id = scr_onUnitEffectDestroy(effect_id);
