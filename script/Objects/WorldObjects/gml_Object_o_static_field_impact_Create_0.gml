event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "static_field", "static_field");
scr_light_off();
scr_damage_init();
image_speed = 1;
alarm[0] = 1;
angle = 0;
len = 0;
depth = -y + 2;
image_yscale = 1;
luft = 0;
is_created = false;
xx = 0;
yy = 0;

if (instance_number(object_index) < 2)
    scr_audio_play_at(6);
