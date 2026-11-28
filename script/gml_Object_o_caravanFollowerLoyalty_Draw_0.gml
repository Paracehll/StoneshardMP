var _loyaltyTiersOffsetX = 0;

for (var _i = 0; _i < loyaltyTiersDataArrayLength; _i += 4)
{
    var _loyaltyTierSpriteWidthPart = loyaltyTiersDataArray[_i];
    
    if (_loyaltyTierSpriteWidthPart > 0)
    {
        var _loyaltyTierSpriteIndex = loyaltyTiersDataArray[_i + 1];
        var _loyaltyTierSpriteWidth = loyaltyTiersDataArray[_i + 2];
        var _loyaltyTierSpriteHeight = loyaltyTiersDataArray[_i + 3];
        draw_sprite_part(_loyaltyTierSpriteIndex, 0, 0, 0, _loyaltyTierSpriteWidthPart, _loyaltyTierSpriteHeight, x + _loyaltyTiersOffsetX, y);
        _loyaltyTiersOffsetX += (_loyaltyTierSpriteWidth + 3);
    }
}

if (hoverID != -4)
    draw_self();

scr_drawText(x + loyaltyTextOffsetX, y + loyaltyTextOffsetY, loyaltyText, 16777215, 1, 1);
