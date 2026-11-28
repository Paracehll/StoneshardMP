event_inherited();

with (target)
{
    other.field_effect_id = scr_onUnitEffectCreate(id, 1708, -300, 0, 0, true);
    other.buff_snd = scr_audio_play_at(2262);
}
