if (alarm[0] > 1)
{
    if (instance_exists(owner) && !is_visible(owner))
        alarm[0] = 1;
}
