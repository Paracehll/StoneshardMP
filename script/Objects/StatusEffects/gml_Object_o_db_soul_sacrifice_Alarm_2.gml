event_inherited();

with (target)
{
    ds_list_add(lock_turn, 1);
    other.loop_sound = scr_audio_play_at_loop(1823);
    other.backAnimation = scr_onUnitEffectCreate(id, 8679, 1, 0, 0, true);
    other.frontAnimation = scr_onUnitEffectCreate(id, 3180, -200, 0, 0, true);
}
