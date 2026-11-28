event_inherited();
global.attack_mode_on = false;

if (isShootingMode)
{
    with (o_skill_attack_mode_shot)
        scr_guiInteractiveEventPerform(id, 23);
}
