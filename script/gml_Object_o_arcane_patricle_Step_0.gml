speed /= 1.15;

if (is_execute)
{
    image_alpha /= 1.1;
    
    if (image_alpha < 0.05)
        instance_destroy();
}
