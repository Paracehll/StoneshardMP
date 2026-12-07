event_inherited();

with (target)
    scr_arcane_particles_spawn(13);

if (instance_exists(owner))
{
    ds_map_add(data, "Stun_Resistance", 15 + (1.5 * owner.WIL));
    ds_map_add(data, "Knockback_Resistance", 15 + (1.5 * owner.WIL));
    ds_map_add(data, "Bleeding_Resistance", 15 + (1.5 * owner.WIL));
    ds_map_add(data, "Damage_Received", -(10 + (0.5 * owner.WIL)));
    aetherShieldAnimationBG = scr_onUnitEffectCreate(owner.id, 6812, 2, 0, 0, true);
    aetherShieldAnimation = scr_onUnitEffectCreate(owner.id, 9573, -350, 0, 0, true);
    aetherShieldAnimationLighting = scr_onUnitEffectCreate(owner.id, 1078, -351, 0, 0, true);
    
    if (!is_load)
    {
        var _duration = 1;
        
        with (target)
        {
            if (audio_emitter_exists(sound_emitter))
                other.buff_snd = audio_play_sound_on(sound_emitter, snd_AetherShield_loop, 1, 3);
            
            if (!buffs_is_change)
                _duration++;
            
            if (is_player())
            {
                _duration += global.open_spells_arcane;
            }
            else if (open_arcane_spells == 0)
            {
                var _size = array_length(skill_id_name);
                
                for (var i = 0; i < _size; i++)
                {
                    var _skill = skill_id_name[i];
                    var _branch = scr_get_value_Dmap(_skill, "Branch");
                    
                    if (_branch == "arcanistics")
                        _duration++;
                }
            }
            else
            {
                _duration += open_arcane_spells;
            }
        }
        
        duration = _duration;
    }
}
