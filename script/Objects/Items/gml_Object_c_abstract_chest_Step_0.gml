event_inherited();
var _opened = false;

if (instance_exists(o_container))
{
    with (o_container)
    {
        if (parent == other.id)
            _opened = true;
    }
}

if (_opened)
{
    image_speed = 0.5;
    
    if (image_index == 3)
        image_speed = 0;
}
else
{
    if (image_index != 0)
        image_speed = 0.5;
    
    if (image_index == 8)
    {
        image_index = 0;
        image_speed = 0;
    }
}
