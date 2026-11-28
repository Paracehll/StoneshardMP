event_inherited();

with (owner)
{
    if (!other.is_load)
        scr_guiAnimation_ext(x, y, 11376);
    
    other.reflection = scr_onUnitEffectCreate(id, 2031, -154, 0, 0, true);
    other.snd = scr_audio_play_at_loop(454);
}

event_user(5);
