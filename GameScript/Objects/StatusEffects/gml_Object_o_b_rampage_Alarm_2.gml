stage = 1;
event_inherited();

if (!is_load)
{
    event_user(11);
    
    if (is_player(target))
        scr_skill_call_passive(6648, target);
}
