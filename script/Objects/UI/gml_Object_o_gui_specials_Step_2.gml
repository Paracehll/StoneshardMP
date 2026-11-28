event_inherited();

if (!enter && !pressed)
{
    with (o_attitudes_menu)
    {
        if (active)
            other.image_index = 2;
        else
            other.image_index = 0;
    }
}
