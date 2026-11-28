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
            _netSpriteStart = 1920;
            _netSprite = 1921;
            _netSpriteEnd = 1922;
            break;
        
        case "medium":
            _netSpriteStart = 1923;
            _netSprite = 1927;
            _netSpriteEnd = 1929;
            break;
        
        case "big":
            _netSpriteStart = 1915;
            _netSprite = 1916;
            _netSpriteEnd = 1919;
            break;
        
        case "high":
            _netSpriteStart = 1930;
            _netSprite = 1931;
            _netSpriteEnd = 1932;
            break;
        
        default:
            _netSpriteStart = 1909;
            _netSprite = 1910;
            _netSpriteEnd = 1914;
            break;
    }
}

spriteIndexStart = _netSpriteStart;
spriteIndexLoop = _netSprite;
spriteIndexEnd = _netSpriteEnd;
offsetBaseX = _netOffsetX;
offsetBaseY = _netOffsetY;
