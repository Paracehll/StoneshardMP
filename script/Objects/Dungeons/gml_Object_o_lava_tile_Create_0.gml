event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "magma", "magma");
tile_grid_weight = 16;
loop_start = 3;
loop_end = 11;
depth -= 15;
animate = true;
scr_light_off();
is_fire_tile = true;
scr_light_grid_set(grid_x, grid_y, 0);
is_spotlight = false;
light_pyrophobia_force = true;

with (scr_guiAnimation(2554, 1, 1, 0))
    scr_set_lt();

with (instance_create_depth(x, y, 0, o_lavatile_bg))
{
    other.lavabg = id;
    depth = other.depth + 78;
}

image_alpha = 1;

if (instance_number(object_index) == 1)
{
    snd = scr_audio_play_at_loop(77, 390);
    audio_sound_gain(snd, 0, 0);
    audio_sound_gain(snd, 1, 1000);
}

duration = 10;
loop_start = 3;
loop_end = 11;
previous_target = -4;
chance = 5;
image_speed = 1;
image_index = irandom(image_number - 2);
mask_image_index = 0;
scr_set_lt();
animation_destroy = true;

if (object_index == o_lava_tile && scr_chance_value(45))
    scr_create_fire_on_tile(x, y, owner, duration);
