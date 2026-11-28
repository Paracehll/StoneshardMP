event_inherited();
event_user(15);
var _spriteIndexNext = spriteIndexNextStart;

if (hasLight)
{
    if (image_index < 12)
        scr_set_lt_multiplier(1);
    else
        scr_set_lt_multiplier(3);
}

if (sprite_index != _spriteIndexNext)
{
    spriteIndexStart = _spriteIndexNext;
    scr_onUnitEffectSpriteUpdate(id, _spriteIndexNext, false);
}
