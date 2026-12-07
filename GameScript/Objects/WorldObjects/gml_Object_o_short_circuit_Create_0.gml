event_inherited();
scr_light_off();
scr_damage_init();
image_speed = 1;
alarm[0] = 1;
angle = 0;

if (instance_exists(o_player))
    len = point_distance(x, y, o_player.x, o_player.y);

depth = -y + 2;
image_yscale = 1;
luft = 2;
is_created = false;
xx = 0;
yy = 0;
enemy_count = 0;

if (!audio_is_playing(snd_skill_shortcircuit_hit))
    scr_audio_play_at(127);
