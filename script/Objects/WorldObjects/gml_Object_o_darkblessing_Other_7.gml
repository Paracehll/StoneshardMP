if (instance_exists(target))
{
    scr_restore_hp(target, 0.13 * target.max_hp, scr_actionsLogGetNameSkill(id));
    scr_effect_create(6120, turns, target, owner);
}

event_inherited();
