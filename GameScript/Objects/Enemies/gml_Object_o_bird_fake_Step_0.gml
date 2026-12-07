if (isFrameDirectionDepend)
{
    var _imageIndex = 0;
    
    if (direction >= 45 && direction < 135)
        _imageIndex = 3;
    else if (direction >= 135 && direction < 225)
        _imageIndex = 6;
    else if (direction >= 225 && direction < 315)
        _imageIndex = 9;
    
    image_index = _imageIndex + ((current_time / 50) % 3);
}

if (outsideRoom)
{
    if (image_alpha == 0)
        instance_destroy(id, false);
    else
        image_alpha = max(0, image_alpha - 0.1);
}
