event_inherited();
scr_tile_mark_clear();
depth = -y + 5;
is_deleting = false;

if (scr_tile_mark_is_block(x, y))
{
    do_erase = false;
    instance_destroy();
}

alarm[2] = 1;
is_visisble_lock = true;
is_destroyed = false;
duration = 30;
len = 0;
angle = 0;

if (instance_exists(o_player))
{
    angle = point_direction(x, y, o_player.x, o_player.y) + 180;
    len = 0;
}

sprite_index = s_smoke_loop;
loop_start = sprite_index;
loop_end = 2030;
image_speed = random_range(0.95, 1.05);
is_activate = false;
image_alpha = 0;
activation_duration = 0;
smoke_id = 0;
