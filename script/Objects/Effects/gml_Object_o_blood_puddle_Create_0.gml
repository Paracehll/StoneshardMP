event_inherited();
name = ds_map_find_value_ext(global.actionsLogAOE, "blood", "blood");
duration = 3;
loop_start = 3;
loop_end = 12;
previous_target = -4;
mask_image_index = 0;
animation_destroy = false;
white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
shine = 0;
is_activate = false;
sprite_shift = random(30) / 10;
image_speed = random_range(0.8, 1.2);

if (!audio_is_playing(snd_statue_blood_pool_created))
    scr_audio_play_at(1902, 260);

scr_damage_init();
target = -4;
owner = -4;
is_crit = false;
skill = "Blood_Puddle";
name = ds_map_find_value(global.skill_name_text, skill);
