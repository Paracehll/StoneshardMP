spd = 5;
image_xscale = random_range(5, 10) / 10;
image_yscale = image_xscale;
xx = x;
yy = y;

if (instance_exists(o_player))
{
    xx = o_player.x;
    yy = o_player.y + random(26);
}
else
{
    instance_destroy();
}
