if (!is_delete)
{
    image_alpha = lerp(image_alpha, 1, 0.35);
    image_xscale = image_alpha;
    
    if (image_alpha >= 0.99)
        is_delete = true;
}
else
{
    image_alpha /= 1.8;
    
    if (image_alpha < 0.05)
        instance_destroy();
}
