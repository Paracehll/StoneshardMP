event_inherited();
event_user(15);
var _spriteIndexNext = -1;
var _multiplierLT = 1;

if (attacks >= 1 && duration <= 3)
{
    switch (duration)
    {
        case 3:
            _spriteIndexNext = spriteIndexNext3Turns;
            break;
        
        case 2:
            _spriteIndexNext = spriteIndexNext2Turns;
            break;
        
        case 1:
            _spriteIndexNext = spriteIndexNext1Turns;
            break;
    }
    
    _multiplierLT = 1;
}
else
{
    _spriteIndexNext = spriteIndexNextBase;
    _multiplierLT = 3;
}

if (hasLight)
    scr_set_lt_multiplier(_multiplierLT);

if (sprite_index != _spriteIndexNext)
{
    spriteIndexLoop = _spriteIndexNext;
    scr_onUnitEffectSpriteUpdate(id, _spriteIndexNext, false);
}
