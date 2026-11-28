if (instance_exists(owner))
{
    if (is_player(owner))
    {
        if (!scr_two_hands_check())
        {
            instance_destroy();
            exit;
        }
    }
}

if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

first_turn = false;
is_attack = false;
event_user(5);
