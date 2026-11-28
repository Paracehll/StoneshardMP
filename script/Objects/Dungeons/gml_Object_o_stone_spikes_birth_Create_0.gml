event_inherited();
blend = make_colour_rgb(231, 137, 22);
image_speed = 1;
cast_frame = 3;
spell = -4;
is_flying = true;
scr_light_off();

with (o_skill_aoe_zone_indicator)
    instance_destroy();

scr_audio_play_at(2053);
