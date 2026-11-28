event_inherited();

if (attacker > 0)
{
    if (attacker != target && !is_player(attacker) && is_player(target))
    {
        with (attacker)
            scr_lifesteal(other.damage, other.target, 9);
    }
}
