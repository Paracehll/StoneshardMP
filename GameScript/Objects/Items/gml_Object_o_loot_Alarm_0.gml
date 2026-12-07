if (visible && speed == 0)
{
    var _shine = instance_create_depth(0, 0, depth - 1, (isGround == 1) ? o_shine : o_shine_water);
    var _spriteWidth = sprite_width / 3;
    var _spriteHeight = sprite_height / 3;
    
    with (_shine)
    {
        owner = other.id;
        offsetX = irandom_range(-_spriteWidth, _spriteWidth);
        offsetY = irandom_range(-_spriteHeight, _spriteHeight);
    }
}

alarm[0] = shine_delay;
