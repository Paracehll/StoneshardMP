event_inherited();

if (isShootingMode)
{
    if (is_activate)
    {
        with (o_skill_attack_mode_shot)
        {
            event_user(0);
            scr_escapeButtonListRemove();
        }
    }
}

global.attack_mode_on = true;
