event_inherited();

if (instance_exists(owner) && instance_exists(target))
{
    if (value == "absorb")
    {
        duration--;
        
        with (target)
        {
            scr_audio_play_at(349);
            scr_onUnitEffectCreate(id, 2552, -352, 0, 0, true, false);
        }
        
        if (duration <= 0)
            instance_destroy();
    }
    else
    {
        duration = min(max_duration, duration + 3);
        var _damage = 0.1 * owner.WIL * (1 + (owner.Arcanistic_Power / 100));
        scr_temp_effect_update(object_index, target, "Arcane_Damage", _damage, 4, 2);
    }
}
