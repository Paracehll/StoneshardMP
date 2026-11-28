event_inherited();

if (spriteIndexPlayOnce == -1)
    scr_onUnitEffectSpriteUpdate(id, spriteIndexEnd);
else
    scr_onUnitEffectSpriteUpdate(id, spriteIndexPlayOnce);

if (imageIndexEndRandom)
    image_index = irandom(image_number - 1);
