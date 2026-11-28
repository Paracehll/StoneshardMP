gravity_direction = -90;
hspeed += lengthdir_x(wind_k, o_controller.wind_direction);
hspeed /= 1.03;
depth = -y;

if (y > yy)
{
    image_alpha = lerp(image_alpha, 0, 0.2);
    
    if (image_alpha < 0.01)
        instance_destroy();
}
else
{
    image_alpha = lerp(image_alpha, 1, 0.05);
}
