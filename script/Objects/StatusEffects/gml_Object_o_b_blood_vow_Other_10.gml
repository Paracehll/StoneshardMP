scr_restore_hp(target, 1, scr_actionsLogGetName(id));
event_inherited();

if (!instance_exists(target))
    instance_destroy();
