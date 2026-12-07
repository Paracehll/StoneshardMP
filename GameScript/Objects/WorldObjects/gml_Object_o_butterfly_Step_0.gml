if (alarm[0] == -1)
{
    depth = -y;
    direction = (360 * sin((current_time / 3800) + seed)) + (360 * sin((current_time / 5100) + seed)) + (360 * sin((current_time / 7000) + 200 + seed));
    image_index = ((direction div 90) * 3) + ((current_time / 60) % 3);
    
    if (isDissapered)
    {
        image_alpha /= 1.05;
        
        if (image_alpha < 0.01)
            instance_destroy();
    }
}
