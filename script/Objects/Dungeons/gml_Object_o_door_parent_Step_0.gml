event_inherited();

if (is_execute)
    is_see_blocked = false;

if (!is_execute)
{
    if ((image_index < 0 || image_index >= (image_number - image_speed)) && image_speed != 0)
    {
        is_execute = true;
        image_speed = 0;
        event_user(14);
        is_see_blocked = false;
        
        with (o_fogrender)
            event_user(2);
    }
}
else if (image_index < 1 && image_speed != 0)
{
    is_execute = false;
    image_speed = 0;
    event_user(15);
    is_see_blocked = true;
    
    with (o_fogrender)
        event_user(2);
}

if (destroyed)
{
    instance_destroy();
    
    with (o_fogrender)
        event_user(2);
}
