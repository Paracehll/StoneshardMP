is_crit = false;
is_fumble = false;
scr_escapeButtonListRemove();

if (!instance_exists(owner))
    exit;

with (o_startcast_loop)
    instance_destroy();

var _is_buff = scr_instance_exists_in_list(833, owner.buffs) != -4;
var _mp_increase = math_round(MPcost * (1 - (0.1 * _is_buff)));
var _fumble = 0;
var _CRIT = false;
var _kd_increase = 1 * (1 - (_is_buff * 0.1));
var _seal_exist = scr_instance_exists_in_list(7518, owner.buffs);
var _category = scr_get_value_Dmap(skill, "Category");
var _is_spell = ds_list_find_index(_category, "Spell") >= 0;
var _spell = __asset_get_index(spell);

if (is_player(owner) && instance_is(target, 3804))
    target = scr_player_enemy_target_validate(target, range);

if (_is_buff)
{
    with (scr_instance_exists_in_list(833, owner.buffs))
        instance_destroy();
}

with (owner)
    last_skill = other.object_index;

if (_category != 0 && (ds_list_find_index(_category, "Attack") >= 0 || _is_spell))
{
    with (scr_instance_exists_in_list(5405, owner.buffs))
    {
        _kd_increase += 0.5;
        
        with (target)
        {
            scr_temp_incr_atr("FMB", 50, 1, id, id, true);
            Miscast_Chance += 50;
        }
    }
    
    scr_skill_call_buff(5405, owner);
    scr_skill_call_buff(539, 5376);
}

scr_skill_mute_damage(_mp_increase);

with (owner)
    attack_type = other.class;

if (_is_spell)
{
    scr_hunger_change(0.005 * _mp_increase);
    scr_thirsty_change(0.0075 * _mp_increase);
    _fumble = scr_chance_value(Miscast_Chance);
    
    if (!_fumble)
        _CRIT = scr_chance_value(owner.Miracle_Chance);
    
    if (is_player(owner))
    {
        if (_fumble)
            scr_skill_call_buff(6166, owner, "Miscast");
        else
            scr_skill_call_buff(6166, owner, "Spell");
    }
    
    if (is_player(owner) && _CRIT)
    {
        if (scr_psy_get("MiracleTime") == 0)
        {
            scr_psy_set("MiracleTime", 10, "miracle_time");
            scr_psy_change("SanitySituational", 0.5, "spell_crit");
        }
    }
    
    var _is_witch = false;
    
    if (scr_chance_value(5))
    {
        with (o_inv_slot)
        {
            if (equipped && ds_map_find_value(data, "idName") == "Witch Hat")
            {
                _is_witch = id;
                break;
            }
        }
    }
    
    if (o_player.Backfire_Damage > 50 && !global.backfire_cd)
    {
        scr_random_speech("highBackfireDMG", 100);
        global.backfire_cd = 10;
    }
    else if (_fumble)
    {
        if (_is_witch)
            scr_random_speech("hat_lineMiscast", 100, 5376, false, 9220290, 0, _is_witch);
        else
            scr_random_speech("MC_" + skill, 100);
        
        scr_magic_fumble(_mp_increase, branch, pointed, name, o_player.id, target);
        scr_characterStatsUpdateAdd("backfire", 1);
        is_fumble = true;
    }
    else if (_is_witch)
    {
        scr_random_speech("hat_lineMiracle", 100, 5376, false, 9220290, 0, _is_witch);
    }
    else
    {
        scr_random_speech(skill, 100);
    }
    
    if (global.backfire_cd)
        global.backfire_cd--;
    
    with (o_Bandit)
    {
        if (visible && state == "attack")
        {
            if (_CRIT)
            {
                if (scr_enemy_find_ally_target(false, false, VSN, true))
                    scr_random_speech("miracleBanditAllies", -4, id);
                else
                    scr_random_speech("miracleBandit", -4, id);
                
                break;
            }
            
            if (!is_fake_mage && Pattern == "Mage")
            {
                if (_fumble)
                    scr_random_speech("miscastMageBandit", -4, id);
                else
                    scr_random_speech("castingMageBandit", -4, id);
                
                break;
            }
            else
            {
                var _target_array = scr_enemy_find_ally_target(true, false, VSN, true);
                var _size = array_length(_target_array);
                
                if (_size > 0)
                {
                    var _is_mage = false;
                    
                    for (var i = 0; i < _size; i++)
                    {
                        var _ally = _target_array[i];
                        
                        if (!_ally.is_fake_mage && _ally.Pattern == "Mage")
                        {
                            _is_mage = true;
                            break;
                        }
                    }
                    
                    if (!_is_mage)
                        scr_random_speech("castingAlliesBandit", -4, id);
                    
                    break;
                }
                else
                {
                    scr_random_speech("castingBandit", -4, id);
                    break;
                }
            }
        }
    }
}
else
{
    scr_hunger_change(0.005 * _mp_increase);
    scr_thirsty_change(0.0075 * _mp_increase);
}

if (!global.is_nocd && !cd_delay)
{
    var _kd = math_round(maxKD) * _kd_increase;
    scr_set_kd(skill, "KD", _kd);
    last_activated = true;
    
    with (owner_skill)
    {
        scr_set_kd(skill, "KD", _kd);
        last_activated = true;
    }
}

with (owner)
    scr_restore_mp(id, -_mp_increase);

if (_is_spell)
{
    if (is_player(owner))
        scr_psy_change("SanitySituational", (-0.01 * _mp_increase) / 24, "spell_cast");
    
    if (!_fumble)
        scr_fatigue_change(0.025 * _mp_increase);
    else
        scr_fatigue_change(0.025 * _mp_increase, false, -100);
    
    if (!scr_dialogue_complete("magic_hint"))
    {
        scr_hintCreate(50, global.cameraHeight / 2, "magic", -4, -4, 0, 0, 1);
        scr_dialogue_complete("magic_hint", 1);
    }
    
    scr_skill_call_passive(6485, owner);
}
else if (!_fumble)
{
    scr_fatigue_change(0.025 * _mp_increase);
}
else
{
    scr_fatigue_change(0.025 * _mp_increase, false, -100);
}

if (_CRIT && _is_spell)
{
    is_crit = true;
    scr_characterStatsUpdateAdd("miracles", 1);
    
    if (scr_passive_skill_is_open(9234, owner))
        scr_effect_create(4052, 1, owner, owner);
    
    var _phantasm = -4;
    
    with (o_astral_phantasm)
    {
        if (is_player(owner))
        {
            _phantasm = id;
            break;
        }
    }
    
    if (branch == "arcanistics")
        scr_skill_call_passive(2193, _phantasm);
}

if (instance_exists(target))
    __show_debug_message(object_get_name(target.object_index) + string(target.x) + string(target.y));

if (pointed == "No Target")
{
    if (duration)
    {
        var _dur = duration;
        
        if (class == "spell")
            _dur = scr_skill_get_duration(duration, 5376);
        
        if (_CRIT)
            _dur = math_round(_dur * max(1, owner.Miracle_Power / 100));
        
        if (!(_seal_exist && _spell == 6693))
        {
            buff_name = _spell;
            buff_duration = _dur;
            alarm[3] = 1;
        }
    }
    else
    {
        scr_cast_spell(spell, target, owner, Armor_Piercing, owner.xx, owner.yy, _CRIT, name);
    }
}
else if (AOE_Len)
{
    scr_cast_aoe_spell(spell, target, owner, Armor_Piercing, owner.xx, owner.yy, main_spell, name, _CRIT);
}
else
{
    scr_cast_spell(spell, target, owner, Armor_Piercing, owner.xx, owner.yy, _CRIT, name);
}

if (cast_snd != -4)
    audio_play_sound(cast_snd, 4, 0);

scr_skill_call_buff(5929, o_player.id);

if (class == "spell")
{
    scr_skill_call_passive(6483, o_player.id);
    
    with (_seal_exist)
    {
        if (is_player(target))
        {
            if (magic_school != other.branch)
                is_new_school = true;
            else
                is_new_school = false;
            
            magic_school = other.branch;
            magic_type = other.pointed;
            
            if (_spell == 6693)
                play_animation = true;
            
            event_user(4);
        }
    }
    
    with (o_b_place_of_power)
    {
        if (is_player(target))
            event_user(4);
    }
    
    scr_backfire_damage_change(5376, 30);
}

global.skill_can_cast = false;
alarm[10] = 4;
var _agressive_mob_validate = true;

with (o_enemy)
{
    if (!is_o_NPC_ancestor && !object_is_ancestor(object_index, o_summoned_entity) && (ai_script == scr_enemy_choose_state || ai_script == scr_enemy_choose_state_animals))
        _agressive_mob_validate = false;
}

if (is_crime && _agressive_mob_validate && !is_player(target) && scr_isSafeLocation())
    scr_npc_disorder();

with (o_floor_target)
{
    target_id = -4;
    event_user(2);
}

with (o_db_crowdcontrol)
    is_attack = false;

if (_category != 0)
{
    if (ds_list_find_index(_category, "Maneuver") >= 0)
    {
        with (o_pass_skill_no_retreat)
        {
            if (is_player(owner))
                update_coordinate = true;
        }
        
        if (scr_atr("classKey") == "Agemon")
            scr_random_speech("maneuverLeo");
        
        scr_skill_call_buff(8800, 5376);
        scr_characterStatsUpdateAdd("maneuvers", 1);
    }
    
    if (ds_list_find_index(_category, "Charge") >= 0)
    {
        scr_characterStatsUpdateAdd("charges", 1);
        
        if (ds_list_find_index(_category, "Attack") >= 0)
        {
            if (scr_atr("classKey") == "Agemon")
                scr_random_speech("attackChargeLeo");
        }
    }
    
    if (ds_list_find_index(_category, "Stance") >= 0)
        scr_characterStatsUpdateAdd("stances", 1);
    
    if (ds_list_find_index(_category, "Maneuver") >= 0 || ds_list_find_index(_category, "Stance") >= 0)
    {
        scr_skill_call_passive(595, o_player.id);
        scr_skill_call_passive(6573, o_player.id);
    }
    
    if (ds_list_find_index(_category, "Attack") >= 0)
    {
        global.is_attack_spell = true;
        
        if (metacategory == "weapon")
        {
            with (o_b_honed_moves)
            {
                if (is_player(target))
                {
                    stage++;
                    event_user(5);
                }
            }
        }
        
        with (o_pass_skill_spirit_and_body)
        {
            if (is_player(owner))
                event_user(5);
        }
        
        with (o_pass_skill_dual_wielding_training)
        {
            if (is_open)
                event_user(3);
        }
    }
    
    if (ds_list_find_index(_category, "Spell") >= 0)
    {
        scr_characterStatsUpdateAdd("spells", 1);
        
        with (o_pass_skill_spirit_and_body)
        {
            if (is_player(owner))
                event_user(3);
        }
    }
    
    scr_skill_call_buff(3022, 5376, ds_list_find_value(_category, 0));
}
