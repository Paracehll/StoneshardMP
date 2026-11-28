event_inherited();
diss /= 1.2;

if (is_activate)
{
    if (lock_movement)
    {
        with (o_player)
            lock_movement = true;
    }
}
else
{
    shine_frame = 0;
}
