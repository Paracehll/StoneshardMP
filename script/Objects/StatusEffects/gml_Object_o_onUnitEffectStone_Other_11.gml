event_inherited();
threshold = scr_approach(threshold, 1, 0.02);

if (threshold == 1)
    scr_onUnitEffectStateUpdate(id, 2);
