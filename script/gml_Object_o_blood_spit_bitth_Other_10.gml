if (instance_exists(owner) && !is_execute)
    point = scr_shoot_target_miss(point, owner, 85 + owner.PRC, false);

event_inherited();
