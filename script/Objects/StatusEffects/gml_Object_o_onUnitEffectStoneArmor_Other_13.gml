event_inherited();
event_user(15);
var _spriteIndexNext = (attacks >= 1) ? spriteIndexNextEnd : spriteIndexNextEndNoDmg;

if (hasLight)
    scr_set_lt_multiplier(1);

if (sprite_index != _spriteIndexNext)
{
    spriteIndexEnd = _spriteIndexNext;
    scr_onUnitEffectSpriteUpdate(id, _spriteIndexNext, false);
}
