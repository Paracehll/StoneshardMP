event_inherited();
var _netSprite = 9502;
var _netSpriteStart = 9502;
var _netSpriteEnd = 9502;
var _netOffsetX = 0;
var _netOffsetY = 0;

with (owner)
{
    _netOffsetX = netOffset[0];
    _netOffsetY = netOffset[1];
    
    switch (netSize)
    {
        case "small":
            _netSprite = 4164;
            _netSpriteStart = 535;
            _netSpriteEnd = 16660;
            break;
        
        case "medium":
            _netSprite = 8743;
            _netSpriteStart = 12821;
            _netSpriteEnd = 4364;
            break;
        
        case "big":
            _netSprite = 7424;
            _netSpriteStart = 13970;
            _netSpriteEnd = 12465;
            break;
        
        case "high":
            _netSprite = 8304;
            _netSpriteStart = 3391;
            _netSpriteEnd = 3814;
            break;
        
        default:
            _netSprite = 12439;
            _netSpriteStart = 14680;
            _netSpriteEnd = 1514;
            break;
    }
}

spriteIndexStart = _netSpriteStart;
spriteIndexLoop = _netSprite;
spriteIndexEnd = _netSpriteEnd;
offsetBaseX = _netOffsetX;
offsetBaseY = _netOffsetY;
