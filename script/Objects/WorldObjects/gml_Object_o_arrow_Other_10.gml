event_inherited();

if (play_impact)
    scr_audio_play_at(1222);

var _arrowInsertChance = 50;
var _isInstantKill = isQuestInstantKill;
var _target = target;
var _arrow_id = id;
var _pass_skill_is_open = false;

if (used_object_index == -4 || is_shield_block)
    _arrowInsertChance = 0;

if (is_player(owner) && !is_shield_block)
{
    if (instance_exists(o_pass_skill_thrift) && o_pass_skill_thrift.is_open)
    {
        _arrowInsertChance = 66;
        _pass_skill_is_open = true;
    }
    
    scr_skill_call_passive(6501, owner, _target);
}

if (instance_exists(target))
{
    if (scr_can_be_broken(target) && !is_shield_block)
    {
        with (owner)
        {
            attack_result = "";
            shoot_attack = true;
            var _attacker_id = id;
            var _isPlayerAttacker = is_player(_attacker_id);
            var _isPlayerTarget = is_player(_target);
            var _isUnitTarget = object_is_ancestor(_target.object_index, o_unit);
            var _targetIsFake = _isUnitTarget && _target.isFakeMob;
            var _crit_chance = CRT * (1 - (_target.Crit_Avoid / 100));
            
            if (_isUnitTarget)
                scr_attack_modifiers_apply(_target, false);
            
            var _final_fumble = FMB + RngPen;
            var _isFumble = scr_chance_value(_final_fumble);
            var _isCrit = !_isFumble && scr_chance_value(_crit_chance);
            var _isBlock = scr_attack_shot_block_chance(_target);
            var _damage = 0;
            
            if (_isInstantKill)
            {
                _isFumble = false;
                _isBlock = false;
            }
            
            if (_isCrit)
                _arrowInsertChance = 35;
            
            with (scr_passive_skill_is_open(494, _target, true))
            {
                _attacker_id.Armor_Piercing -= 10;
                is_stack_add = true;
                target = _attacker_id;
                event_user(3);
                is_stack_add = false;
            }
            
            with (_target)
            {
                last_attacker = _attacker_id;
                last_range_damage = 0;
                scr_FSM_damage_trigger();
                alarmPercent = 100;
            }
            
            if (_isBlock)
            {
                if (scr_chance_value(scr_chance_value(_pass_skill_is_open ? (0.5 * _target.PRR) : _target.PRR)))
                    _arrowInsertChance = 0;
                
                _damage = scr_attack_result_block(_target, false, false, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, _isFumble, false, _isCrit, _arrow_id.Body_Part);
                
                with (_arrow_id)
                {
                    if (used_object_index != -4 && !isSlingAmmo)
                    {
                        with (scr_loot_drop(x, y, loot_object))
                        {
                            stack = 1;
                            shader_diss = 300;
                        }
                    }
                }
            }
            else if (_isFumble)
            {
                if (scr_chance_value(_pass_skill_is_open ? (0.5 * _final_fumble) : _final_fumble))
                    _arrowInsertChance = 0;
                
                _damage = scr_attack_result_fumble(_target, false, false, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, false, _arrow_id.Body_Part);
            }
            else
            {
                if (_isInstantKill)
                    _damage = true;
                else if (scr_attack_result_hit(_target, false, false, _isUnitTarget, _isPlayerTarget, _isPlayerAttacker, _isCrit, _arrow_id.Body_Part))
                    _damage = true;
                
                if (_damage)
                {
                    with (_target)
                        scr_blood_emit(2 + random(6), 5 + random(10), point_direction(_attacker_id.x, _attacker_id.y, x, y) + 90, part_order);
                    
                    if (_isCrit && is_player() && object_is_ancestor(_target.object_index, o_enemy) && _target.typeID != "beast" && _target.typeID != "spawner")
                    {
                        switch (scr_atr("classKey"))
                        {
                            case "Woodward":
                                scr_random_speech("killCritShot_Dirwin");
                                break;
                            
                            default:
                                scr_random_speech("killCritShot");
                        }
                    }
                }
                
                if (_isPlayerTarget && !_isBlock)
                    scr_duration_decrese(_target.duration_damage * 0.1, scr_get_body_slot(_target.Body_Part), id);
            }
            
            if (_isPlayerAttacker)
            {
                var _k = 0.1;
                scr_duration_decrese_simple(_k, scr_get_weapon_id_equipped());
                
                with (_target)
                {
                    if (object_is_ancestor(object_index, o_NPC))
                        scr_npc_attack_crime();
                }
            }
            
            shoot_attack = false;
            
            if (_targetIsFake)
            {
                _arrowInsertChance = 0;
                
                with (_arrow_id)
                {
                    if (used_object_index != -4)
                    {
                        with (scr_loot_drop(target_x + irandom_range(-3, 3), target_y + irandom_range(-3, 3), used_object_index))
                        {
                            stack = 1;
                            image_angle = (_arrow_id.hspeed > 0) ? -45 : -135;
                            sprite_index = __asset_get_index(sprite_get_name(_arrow_id.sprite_index) + "_used");
                            event_user(2);
                            shader_diss = 350;
                        }
                    }
                }
            }
        }
    }
}

if (is_player(owner))
    scr_noise_attack_check(owner, target, x div 26, y div 26);

if (is_shield_block)
{
    with (owner)
    {
        attack_result = "miss";
        scr_skill_call_buff(259, _arrow_id.target, "absorb");
    }
}

if (scr_chance_value(_arrowInsertChance))
{
    if (isSlingAmmo)
    {
        if (used_object_index != -4)
        {
            with (scr_loot_drop(x, y, loot_object))
                stack = 1;
        }
    }
    else
    {
        scr_enemy_inventory_add(target, loot_object);
    }
}
else if (isSlingAmmo)
{
    scr_guiAnimation(16865);
}

with (o_hunters_mark)
    event_user(0);

with (o_pierce_through_missile)
{
    if (scr_array_get_index(arrow_id_array, _arrow_id) != -1)
    {
        attack_result = _arrow_id.owner.attack_result;
        target = _arrow_id.target;
        event_user(0);
    }
}

if (_isInstantKill)
{
    with (target)
    {
        if (sprite_index == s_RC_Deserter_headshot)
        {
            scr_cutscene_black_tablet_bandit_headshot();
            break;
        }
        
        HP = 0;
    }
}

with (o_headshot)
    event_user(0);

with (o_long_range_shot)
    instance_destroy();

with (o_distracting_shot)
{
    arrow_target = _arrow_id.target;
    event_user(0);
}

with (o_seize_the_initiative)
{
    target = _arrow_id.target;
    event_user(0);
}

__show_debug_message("ev0_end " + string(id));
