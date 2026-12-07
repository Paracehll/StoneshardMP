event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "poison", "poison");
duration = 30;
sprite_index = s_smoke_loop;
image_speed = random_range(0.9, 1.1);
image_blend = make_color_rgb(172, 191, 121);
depth = -y;
Poison_Damage = 4;
