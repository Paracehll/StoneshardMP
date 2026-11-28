if (instance_exists(target))
    scr_skill_create_impact(target.x + irandom_range(2, -2), target.y + irandom_range(2, -2), 1772);
else
    instance_destroy();
