stage = 1;
event_inherited();

if (!is_load)
{
    scr_skill_call_passive(6435, owner);
    event_user(11);
}
