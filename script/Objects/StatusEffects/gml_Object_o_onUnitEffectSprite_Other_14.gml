event_inherited();

if (spriteIndexPlayOnce == -1)
    scr_onUnitEffectSpriteUpdate(id, spriteIndexStart);
else
    scr_onUnitEffectSpriteUpdate(id, spriteIndexPlayOnce);

if (imageIndexStartRandom)
    image_index = irandom(image_number - 1);
