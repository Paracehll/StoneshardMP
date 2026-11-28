var _hours = scr_timeGetPassed(timestamp, 2);

if (_hours >= 6)
{
    death_sound = -4;
    instance_destroy();
}
