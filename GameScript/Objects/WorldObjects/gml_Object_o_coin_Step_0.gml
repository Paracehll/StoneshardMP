if (!instance_exists(owner) || owner.draw_sprite_index)
{
    instance_destroy();
    exit;
}

depth = owner.depth - 1;
x = lerp(x, targ_x, 0.1);

if (vspeed > 0 && gravity > 0 && y > targ_y)
    instance_destroy();
