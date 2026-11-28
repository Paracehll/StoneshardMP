event_inherited();

if (instance_exists(boulder) && instance_number(o_petrification) == 1)
{
    with (boulder)
    {
        last_attacker = id;
        scr_skill_call_passive(6543, other.owner);
        event_user(3);
    }
}
