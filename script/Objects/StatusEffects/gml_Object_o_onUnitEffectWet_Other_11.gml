event_inherited();
image_alpha = scr_approach(image_alpha, 1, 0.02);

if (image_alpha == 1)
    scr_onUnitEffectStateUpdate(id, 2);
