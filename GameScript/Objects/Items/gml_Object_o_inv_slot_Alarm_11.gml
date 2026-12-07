if (visible && !select)
{
    var _shine = instance_create_depth(0, 0, -12104, o_shine);
    
    with (_shine)
    {
        owner = other.id;
        offsetX = irandom_range(10, other.sprite_width - 20);
        offsetY = irandom_range(10, other.sprite_height - 20);
    }
}

alarm[11] = shineDelay;
