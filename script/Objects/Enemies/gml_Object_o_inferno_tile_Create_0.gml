event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "inferno", "inferno");
tile_grid_weight = 20;
scr_light_grid_set(grid_x, grid_y, 2);
is_spotlight = false;
light_pyrophobia_force = true;
scr_light_off();
is_fire_tile = true;
image_speed = 1;
is_execute = false;

if (instance_number(object_index) == 1)
{
    snd = scr_audio_play_at_loop(78, 390);
    audio_sound_gain(snd, 0, 0);
    audio_sound_gain(snd, 1, 1000);
}

repeat (4)
{
    with (instance_create_depth((x - 13) + irandom_range(-10, 10), (y - 13) + irandom_range(-10, 10), 0, o_burning_decails))
        owner = other.id;
}

duration = 10;
loop_start = 3;
loop_end = 12;
previous_target = -4;
chance = 5;
sprite_index = choose(s_inferno_loop_big, s_inferno_loop_small);
image_index = random(image_number);
scr_set_lt();
first_move = true;
last_enemy_count = 0;
alpha_k = alpha;
animation_destroy = true;
