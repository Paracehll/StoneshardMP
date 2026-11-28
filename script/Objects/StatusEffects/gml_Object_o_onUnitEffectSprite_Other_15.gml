event_inherited();

if (!hasLoop)
{
    instance_destroy();
    exit;
}

if (spriteIndexPlayOnce == -1)
    scr_onUnitEffectSpriteUpdate(id, spriteIndexLoop);
else
    scr_onUnitEffectSpriteUpdate(id, spriteIndexPlayOnce);

if (imageIndexLoopRandom)
    image_index = irandom(image_number - 1);
