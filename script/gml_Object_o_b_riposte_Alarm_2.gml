event_inherited();

if (!is_load)
{
    scr_skill_call_buff(6082, owner);
    
    with (owner)
        scr_guiAnimation_ext(x, y, 361, 1, 1);
}

event_user(5);
