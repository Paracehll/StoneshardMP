target = scr_skill_reflection(target);

with (owner)
{
    scr_guiAnimation_ext(x, y, 15920);
    scr_audio_play_at(160);
}

event_inherited();
