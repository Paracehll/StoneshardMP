event_inherited();

if (is_activate)
{
    with (owner)
    {
        if (state == "attack" || state == "npc combat")
            scr_morale_reduce(-(-2 * Tier), id, false, true);
    }
}
