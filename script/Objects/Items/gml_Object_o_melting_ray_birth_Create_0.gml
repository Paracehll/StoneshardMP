event_inherited();
scr_light_off();
cast_frame = 7;
spell = 5481;
image_speed = 1;

with (o_skill_aoe_zone_indicator)
    instance_destroy();

scr_audio_play_at(choose(1987, 1988));
