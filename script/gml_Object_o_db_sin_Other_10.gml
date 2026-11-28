event_inherited();

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

stage++;
var _target = target;

with (owner)
{
    if (scr_tile_distance(_target, id) <= VSN && scr_enemy_vision_check(_target))
        other.stage--;
}

event_user(5);
