event_inherited();
var _spriteIndexStart = -1;
var _spriteIndexLoop = -1;
var _spriteIndexEnd = -1;

with (owner)
{
    switch (object_index)
    {
        case o_crypt_warden:
            _spriteIndexStart = 7276;
            _spriteIndexLoop = 327;
            _spriteIndexEnd = 2539;
            break;
        
        case o_mortician:
            _spriteIndexStart = 3511;
            _spriteIndexLoop = 13158;
            _spriteIndexEnd = 13179;
            break;
        
        default:
            _spriteIndexStart = 1657;
            _spriteIndexLoop = 1659;
            _spriteIndexEnd = 1660;
            break;
    }
}

spriteIndexStart = _spriteIndexStart;
spriteIndexLoop = _spriteIndexLoop;
spriteIndexEnd = _spriteIndexEnd;
