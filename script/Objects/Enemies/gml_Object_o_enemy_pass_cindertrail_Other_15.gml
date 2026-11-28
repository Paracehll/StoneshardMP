event_inherited();

if (scr_chance_value(33) && instance_exists(target))
    scr_create_fire_on_tile(target.x, target.y, owner, 2);
