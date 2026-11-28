if (!first_turn)
{
    if (instance_exists(target))
    {
        if (target.xx == target_x && target.yy == target_y)
        {
            stage++;
            event_user(5);
        }
    }
}

if (instance_exists(target))
{
    target_x = target.xx;
    target_y = target.yy;
}

first_turn = false;
