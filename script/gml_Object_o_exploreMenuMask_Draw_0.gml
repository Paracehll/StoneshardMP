draw_sprite(topPartSprite, 0, x, y);

if (middlePartSpriteHeight)
    draw_sprite_part(middlePartSprite, 0, 0, 0, middlePartSpriteWidth, middlePartSpriteHeight, x, y + topPartSpriteHeight);

draw_sprite(bottomPartSprite, 0, x, y + topPartSpriteHeight + middlePartSpriteHeight);
