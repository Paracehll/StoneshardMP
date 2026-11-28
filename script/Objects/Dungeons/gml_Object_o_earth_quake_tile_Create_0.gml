event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "earthquake", "earthquake");
tile_grid_weight = 16;
visible = false;
image_speed = 0;
is_execute = false;
scr_light_off();
duration = 10;
loop_start = 3;
loop_end = 12;
previous_target = -4;
chance = 5;
sprite_index = choose(s_earthquake_01, s_earthquake_02, s_earthquake_03, s_earthquake_04);
first_move = true;
last_enemy_count = 0;
alpha_k = alpha;
snd = -4;

if (instance_number(object_index) == 1)
    snd = scr_audio_play_at_loop(2040);

animation_destroy = true;
