event_inherited();

if (instance_exists(target))
{
    if (is_player(target))
    {
        if (!scr_two_hands_check())
            instance_destroy();
    }
}
