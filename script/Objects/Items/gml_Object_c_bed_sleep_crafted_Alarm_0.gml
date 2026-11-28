var _days = scr_timeGetPassed(timestamp, 3);

if (_days >= 1)
{
    death_sound = -4;
    instance_destroy();
}
