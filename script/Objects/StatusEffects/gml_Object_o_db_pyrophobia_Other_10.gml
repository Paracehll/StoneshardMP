event_inherited();

with (target)
{
    if (state == "attack" || state == "npc combat")
        scr_morale_reduce(-(-2 * Tier), id, false, true);
}
