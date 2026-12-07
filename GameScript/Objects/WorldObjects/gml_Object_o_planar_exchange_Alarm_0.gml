scr_onUnitEffectDestroy(9475, false);

if (instance_exists(owner))
{
    var _target1 = target_array[0];
    var _target2 = target_array[1];
    var _copy_array = [];
    var _length = array_length(target_array);
    var _skill_denied = false;
    
    for (var i = 0; i < _length; i++)
    {
        _target1 = target_array[i];
        _target2 = target_array[1 - i];
        
        if (instance_exists(_target1) && _target1.isFakeMob)
        {
            with (_target1)
                scr_fakeEnemyDestroy(true, true);
            
            with (_target2)
                scr_arcane_particles_spawn(11);
            
            _skill_denied = true;
            break;
        }
        
        if (instance_exists(_target1) && scr_instance_exists_in_list(3968, _target1.buffs))
        {
            var _new_target = scr_skill_reflection(_target1, _target2, true);
            
            if (_new_target == _target1)
            {
                _skill_denied = true;
                break;
            }
            else
            {
                _target1 = _new_target;
                break;
            }
        }
    }
    
    if (_skill_denied)
    {
        instance_destroy();
        exit;
    }
    else
    {
        target_array[0] = _target1;
        target_array[1] = _target2;
    }
    
    var _teleport_start = function(arg0)
    {
        with (arg0)
        {
            var _xx = x;
            var _yy = y;
            
            with (scr_animationCreate(x, y, 941, depth - 11, true))
                scr_set_lt();
            
            if (!audio_is_playing(snd_planarexchange_teleport_cast))
                scr_audio_play_at(2361);
            
            scr_arcane_particles_spawn(11);
            scr_shockwaveCreate(arg0.x - 1, arg0.y - 11, 70, 30);
            scr_unitRenderHiddenUpdate(id, true);
            
            if (is_o_NPC_ancestor)
            {
                if (state == "work" && instance_exists(target) && instance_is(target, 4565))
                {
                    if (scr_tile_distance(id, target) <= 2)
                    {
                        _xx = scr_round_cell(target.x) + 13;
                        _yy = scr_round_cell(target.y) + 13;
                    }
                    
                    state = "idle";
                    scr_update_FSM_NPC();
                    state = "move_to_work";
                }
            }
            
            return [_xx, _yy];
        }
    };
    
    var _coord_array = _teleport_start(_target1);
    
    if (__is_undefined(_coord_array))
    {
        instance_destroy();
        exit;
    }
    
    var _xx1 = _coord_array[0];
    var _yy1 = _coord_array[1];
    _coord_array = _teleport_start(_target2);
    
    if (__is_undefined(_coord_array))
    {
        instance_destroy();
        exit;
    }
    
    var _xx2 = _coord_array[0];
    var _yy2 = _coord_array[1];
    var _distance = scr_tile_distance(_target1, _target2);
    
    with (_target1)
        scr_change_coordinat(_xx2, _yy2, id, true, true, true);
    
    with (_target2)
        scr_change_coordinat(_xx1, _yy1, id, true, true, true);
    
    if (instance_exists(_target1) && instance_exists(_target2))
    {
        with (_target1)
            scr_setside(_target2);
        
        with (_target2)
            scr_setside(_target1);
        
        var _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
        Arcane_Damage = (6 * (1 + (owner.Arcanistic_Power / 100))) + (1 * (1 + (owner.Arcanistic_Power / 100)) * _distance * _crit);
        
        var _apply_damage = function(arg0)
        {
            if (instance_exists(arg0))
            {
                if (arg0.id != owner.id)
                {
                    damage = scr_skill_damage(arg0, false);
                    
                    if (instance_exists(arg0))
                    {
                        if (scr_chance_value(80 * ((owner.Magic_Power + owner.Arcanistic_Power) / 100) * (1 - (arg0.Stun_Resistance / 100))))
                        {
                            if (scr_chance_value(50))
                                scr_effect_create(5930, 3, arg0, arg0);
                            else
                                scr_effect_create(5920, 2, arg0, arg0);
                        }
                        
                        if (arg0.typeID == "human" && is_crit)
                        {
                            if (scr_chance_value(owner.Miracle_Power - 100 - arg0.Vitality))
                                scr_effect_create(5915, 1, arg0, arg0);
                        }
                        
                        if (!arg0.is_neutral && !instance_is(arg0, 1409))
                        {
                            scr_temp_effect_update(object_index, arg0, "Weapon_Damage", -0.5 * owner.WIL, 3, 2);
                            scr_temp_effect_update(object_index, arg0, "Hit_Chance", -0.5 * owner.WIL, 3, 2);
                            scr_temp_effect_update(object_index, arg0, "FMB", 0.5 * owner.WIL, 3, 2);
                        }
                    }
                }
            }
            
            scr_teleportation_calls(arg0, owner);
            
            with (arg0)
                scr_noise_produce(scr_noise_spell_cast(), grid_x, grid_y);
        };
        
        if (instance_exists(o_contract_prison_marker) && (instance_is(_target1, 4563) || instance_is(_target2, 4563)))
        {
            with (scr_dialogue_prisoner_teleport_decide_npc(_target1, _target2))
                scr_dialogue_prisoner_teleport_check_start();
        }
        
        _apply_damage(_target1);
        _apply_damage(_target2);
    }
}

alarm[1] = 26;
