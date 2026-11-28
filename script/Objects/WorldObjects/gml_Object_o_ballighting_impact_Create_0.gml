event_inherited();
culling = 2;
owner = -4;
image_alpha = scr_chance_value(30);
sprite_index = choose(s_ballparts_onground01, s_ballparts_onground02, s_ballparts_onground03, s_ballparts_onground04);
scr_set_lt();

if (!audio_is_playing(snd_skill_balllightning_appear))
    scr_audio_play_at(559);
