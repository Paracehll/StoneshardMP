event_inherited();

if (!instance_exists(target))
{
    instance_destroy();
}
else
{
    x += stonemod_dx;
    y += stonemod_dy;
    
    if (stonemod_under)
        depth = target.depth + 1;
}
