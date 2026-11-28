if (instance_exists(owner) && !owner.visible && turns > 0)
{
    with (owner)
        scr_spriteTransformUpdate();
    
    x = owner.stX;
    y = owner.stY;
    image_yscale = owner.stScaleY;
    diss = lerp(diss, 1, 0.3);
}
else if (diss < 0.01)
{
    instance_destroy();
}
else
{
    diss = lerp(diss, 0, 0.3);
}
