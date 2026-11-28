if (instance_exists(point) && instance_exists(owner) && !is_execute)
    point = scr_shoot_target_miss(point, owner, 65 + owner.AGL + owner.PRC, false);

event_inherited();
