event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "fire", "fire");
tile_grid_weight = 14;
tilemark_collision_type = 3;
animation_destroy = true;
owner = -4;
scr_light_off();
scr_set_lt();
is_fire_tile = true;

if (!collision_circle(x, y, 100, object_index, 0, 1))
    snd = scr_audio_play_at_loop(2022, 260);

duration = 4;
loop_start = 5;
loop_end = 14;
child = -4;
image_speed = random_range(0.8, 1.2);
lumalpha = 0;
alpha = 0;
scr_light_grid_set(grid_x, grid_y, 2);
is_spotlight = false;
light_pyrophobia_force = true;
var _colisionFire = collision_point(x, y, object_index, 0, 1);

if (_colisionFire)
{
    instance_destroy();
    ds_grid_set(o_controller.markgrid, grid_x, grid_y, _colisionFire);
}

if (!scr_is_ground(x, y))
    instance_destroy();
