event_inherited();
image_speed = 1;
blend = make_colour_rgb(231, 137, 22);
cast_frame = 3;
spell = -4;
is_flying = true;

with (o_manticore)
    scr_skill_set_animation(74, "bonefires", false, false, true);

scr_light_off();
scr_audio_play_at(241);
