event_inherited();

if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

event_user(5);
effect_id = scr_onUnitEffectCreate(target, 1829, -56);
