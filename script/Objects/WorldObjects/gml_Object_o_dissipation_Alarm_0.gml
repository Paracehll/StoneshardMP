var _hit = 0;

with (owner)
    _hit = scr_skill_attack();

if (_hit)
{
    scr_effect_create(6182, 1, target, owner);
    scr_effect_create(9160, 1, owner, owner);
}

with (target)
{
    with (scr_guiAnimation(1683, 1, 1, 0))
        scr_set_lt();
}

instance_destroy();
