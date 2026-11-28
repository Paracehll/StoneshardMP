event_inherited();
sprite_index = choose(s_dragonflies, s_dragonflies_blue, s_dragonflies_green);
image_speed = 0;
direction = irandom(360);
seed = random_range(20, 40);
alarm[0] = seed;
snd = scr_audio_play_at_loop(245);
