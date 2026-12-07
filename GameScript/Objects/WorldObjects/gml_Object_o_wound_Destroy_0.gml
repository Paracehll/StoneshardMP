event_inherited();

if (instance_exists(target))
{
    if (is_player(target))
    {
        with (slot)
            is_injured = false;
    }
}
