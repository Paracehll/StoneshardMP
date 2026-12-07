if (is_player(target))
{
    if (!animation_destroy)
        instance_destroy();
    else
        is_execute = true;
}
