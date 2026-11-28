if (count < MaxCount)
{
    sprite_index = s_bell_loop;
    count++;
}
else
{
    MaxCount = 0;
    count = 0;
    sprite_index = s_bell_end;
}

if (sprite_index == s_bell_end)
{
    image_speed = 0;
    image_index = 0;
}
