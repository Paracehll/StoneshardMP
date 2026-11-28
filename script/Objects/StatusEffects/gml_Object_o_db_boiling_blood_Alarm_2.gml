event_inherited();

with (owner)
{
    scr_guiAnimation_ext(x, y, 15271, 1, 1, 0);
    scr_audio_play_at(699);
}

with (target)
    other.field_effect_id = scr_onUnitEffectCreate(id, 1325, -303, 0, 0, true);
