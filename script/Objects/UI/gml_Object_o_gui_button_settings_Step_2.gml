event_inherited();

if (!enter && !pressed)
{
    if (instance_exists(o_close_panel))
        image_index = 2;
    else
        image_index = 0;
}
