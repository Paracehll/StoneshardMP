scr_playerSpriteUpdate();

if (abs(diss) > 5)
{
    if (diss < 0)
        sprite_index = global.playerSpriteArray[2];
    else
        sprite_index = global.playerSpriteArray[3];
}
else if (!scr_unitBlinkUpdate())
{
    sprite_index = global.playerSpriteArray[0];
}
else
{
    sprite_index = global.playerSpriteArray[1];
}

spr = sprite_index;
