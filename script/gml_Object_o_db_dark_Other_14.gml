if (is_hit_chance)
{
    with (attacker)
    {
        if (!night_vision)
        {
            Hit_Chance += -5;
            FMB += 5;
            stats_is_change = true;
        }
    }
}
