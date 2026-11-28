event_inherited();

if (owner == target)
    sigil_target_effect_id = scr_onUnitEffectCreate(owner, 9204, -200, 0, 0, true);
else
    sigil_target_effect_id = scr_onUnitEffectCreate(target, 2355, -200, 0, 0, true);
