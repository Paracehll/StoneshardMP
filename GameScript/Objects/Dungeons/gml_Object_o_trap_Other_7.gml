if (image_speed > 0)
{
    image_index = image_number - 1;
    locate = 1;
    is_disarm = 1;
    
    with (o_floor_target)
        can_move = true;
}
else
{
    image_index = 0;
}

image_speed = 0;
