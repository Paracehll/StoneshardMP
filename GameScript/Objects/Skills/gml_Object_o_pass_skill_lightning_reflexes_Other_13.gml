event_inherited();

if (is_open && instance_exists(owner))
{
    with (target)
    {
        CRT -= 5;
        Hit_Chance -= 5;
        CRTD -= (other.owner.Crit_Avoid / 2);
        stats_is_change = true;
    }
}
