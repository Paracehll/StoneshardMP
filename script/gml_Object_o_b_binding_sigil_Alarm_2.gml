event_inherited();
var _id = id;

if (target != owner)
{
    ds_map_add(data, "Damage_Received", -33);
    sigil_target_effect_id = scr_onUnitEffectCreate(target, 7742, -200, 0, 0, true);
    
    with (sigil_target_effect_id)
        other.sigil_loop = scr_audio_play_at_loop(1820);
}
else
{
    if (binding_target == -4)
    {
        with (o_b_binding_sigil)
        {
            if (owner == other.owner && id != other.id)
                other.binding_target = target;
        }
    }
    
    sigil_caster_effect_id = scr_onUnitEffectCreate(owner, 320, -200, 0, 0, true);
}
