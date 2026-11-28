event_inherited();
angle = 0;
is_execute = false;
depth = -y + 5;
image_speed = random_range(0.9, 1.1);
sprite_index = choose(s_leechlord_tentacle_miss, s_empty, s_empty, s_empty, s_empty);
image_xscale = choose(-1, 1);
target_angle = random_range(-12, 12);
target_yscale = random_range(0.8, 1.2);
scr_light_off();

if (place_meeting(x, y, o_unit))
    sprite_index = s_empty;

if (sprite_index != s_empty)
{
    if (!audio_is_playing(snd_leechlord_tentacle_miss))
        scr_audio_play_at(109);
}
