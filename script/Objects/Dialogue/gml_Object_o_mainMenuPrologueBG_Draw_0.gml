event_inherited();
draw_sprite(charSprite, charImageIndex, x + 110, y + 107);
charImageIndex += charImageSpeed;

if (charImageIndex == charImageNumber)
{
    if (charSprite == charSpriteHands)
        charSprite = charSpriteIdle;
    else if (scr_chance_value(50))
        charSprite = charSpriteHands;
    
    charImageIndex = 0;
}
