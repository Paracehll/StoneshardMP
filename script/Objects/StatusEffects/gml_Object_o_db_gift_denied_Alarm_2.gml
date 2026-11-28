event_inherited();
ds_map_add(data, "Lifesteal", -33);

with (owner)
{
    scr_guiAnimation_ext(x, y, 2856, 1, 1, 0);
    scr_audio_play_at(2197);
}

with (target)
    other.effect_id = scr_onUnitEffectCreate(id, 4583, -303, 0, 0, true);
