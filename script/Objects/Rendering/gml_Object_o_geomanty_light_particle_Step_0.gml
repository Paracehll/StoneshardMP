event_inherited();
image_alpha /= 1.01;

if (image_alpha <= 0.05)
    instance_destroy();

with (light)
{
    alpha = 0.4 * other.image_alpha;
    lumalpha = 0.4 * other.image_alpha;
    x = other.x;
    y = other.y;
}
