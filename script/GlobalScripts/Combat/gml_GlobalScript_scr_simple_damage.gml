function scr_simple_damage(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_simple_damage"))
    {
        if (global.__smh_scr_simple_damage)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_simple_damage", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = 200;
    
    if (!instance_exists(arg0) || __is_undefined(arg1))
        return false;
    
    var _id = id;
    var _hit_dmg, _is_player_last_attacker;
    
    with (arg0)
    {
        _hit_dmg = math_round(arg1);
        var _hp = HP;
        var _dir = point_direction(other.x, other.y, x, y);
        var _is_player = is_player();
        var _is_unit = object_is_ancestor(object_index, o_unit);
        _is_player_last_attacker = is_player(last_attacker);
        HP -= _hit_dmg;
        HP = max(0, HP);
        diss += arg2;
        drawdir = _dir;
        
        if (_is_unit)
        {
            in_battle = 1;
            
            if (reflection_attacker != -4)
            {
                last_attacker = reflection_attacker;
                reflection_attacker = -4;
            }
            
            is_damage_taken = 2;
            
            if (!_is_player)
            {
                if (is_o_NPC_ancestor)
                {
                    if (_is_player_last_attacker && !instance_is(_id, 5900))
                        scr_npc_attack_crime();
                    
                    if (state == "KO" && HP < 1)
                        HP = 1;
                }
                else if (is_o_enemy_ancestor)
                {
                    if (state == "idle" && animation_state == "aIdle")
                        scr_enemy_stop_animation();
                }
                
                if (_is_player_last_attacker)
                {
                    scr_characterStatsUpdateAdd("damage", _hit_dmg);
                    scr_characterStatsUpdateMax("damageHighest", _hit_dmg);
                }
                
                path = -1;
            }
            else
            {
                if (global.playerGodMode)
                    HP = _hp;
                
                scr_stop_player();
                scr_characterStatsUpdateAdd("damageReceived", _hit_dmg);
                scr_characterStatsUpdateMax("damageReceivedHighest", _hit_dmg);
            }
            
            var _buffs_size = ds_list_size(buffs);
            
            for (var i = 0; i < _buffs_size; i++)
            {
                with (ds_list_find_value(buffs, i))
                {
                    damage = _hit_dmg;
                    event_user(1);
                }
            }
            
            with (o_skill_passive)
            {
                if (owner == arg0)
                {
                    target = arg0;
                    damage = _hit_dmg;
                    event_user(12);
                }
            }
        }
    }
    
    scr_rest_disable(arg0);
    
    with (arg0)
    {
        scr_morale_hit(_hit_dmg, id, _is_player_last_attacker);
        scr_enemy_AI_damage_trigger();
    }
    
    if (instance_exists(arg0))
        scr_unit_try_invoke_post_damage(arg0, id);
    
    return _hit_dmg;
}
