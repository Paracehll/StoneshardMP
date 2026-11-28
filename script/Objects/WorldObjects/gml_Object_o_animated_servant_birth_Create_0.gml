event_inherited();
scr_set_lt();
alpha = 0;
lumalpha = 0;
image_speed = 1;
cast_frame = 32;
is_flying = false;
spell = 3982;

with (o_manticore)
{
    scr_skill_set_animation(15562, "servantSpawn", true, true, true);
    scr_audio_play_at(2408);
}
