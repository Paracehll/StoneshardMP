with (o_player)
    lock_movement = false;

range = 1;
event_user(2);

with (instance_create_depth(mouse_x, mouse_y, 0, o_skill_tile_indicator))
    range = other.range;
