if (instance_exists(owner))
{
    with (owner)
    {
        other.depth = depth - 1;
        other.x = draw_x;
        other.y = draw_y;
        other.image_xscale = sign(image_xscale);
        other.waveMeeting = hasFootwave;
    }
    
    if (waveMeeting)
    {
        if (!visible && sprite_index == -1)
        {
            visible = true;
            image_speed = 1;
        }
        
        if (!waveMeetingPrevious)
        {
            sprite_index = spriteStart;
            image_index = 0;
        }
    }
    else
    {
        if (visible && sprite_index == -1)
        {
            visible = false;
            image_speed = 0;
        }
        
        if (waveMeetingPrevious)
        {
            sprite_index = spriteEnd;
            image_index = 0;
        }
    }
    
    waveMeetingPrevious = waveMeeting;
}
else
{
    instance_destroy();
}
