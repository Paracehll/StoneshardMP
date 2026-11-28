function scr_stateAttack()
{
    var _is_visual_need = scr_isAttackVisualTransitionNeed(id);
    
    if (state != "attack" && ai_is_on && _is_visual_need)
    {
        if (scr_actionsLogVisible())
            scr_actionsLog("enemyHostile", [scr_actionsLogGetName(id), scr_actionsLogGetDirection(5376, id)]);
        
        if (faction_key == "Brigand")
        {
            var _carouse_tag = "";
            
            if (global.floor_counter != 0)
            {
                if (scr_instance_exists_in_list(5938))
                    _carouse_tag = "hostileDrunkBandit";
                else if (scr_instance_exists_in_list(6130))
                    _carouse_tag = "hostileDrugsBandit";
                else if (scr_instance_exists_in_list(5956))
                    _carouse_tag = "hostileAftermathBandit";
                
                if (_carouse_tag != "")
                {
                    if (!scr_random_speech(_carouse_tag, -4, id))
                        _carouse_tag = "";
                }
            }
            
            if (_carouse_tag == "")
            {
                var _lvl = scr_atr("LVL");
                var _lvl_cap = _lvl / 6;
                
                if (Tier > _lvl_cap && abs(Tier - _lvl_cap) >= 1)
                    scr_random_speech("aggroStrongBandit", -4, id);
                
                if (scr_enemy_find_ally_target(false, false, VSN, true))
                {
                    if (scr_atr("classKey") == "Reaver")
                    {
                        if (global.floor_counter == 0)
                            scr_random_speech("hostileSurfaceAlliesBandit_Dwarf", -4, id);
                    }
                    else if (global.floor_counter != 0)
                    {
                        scr_random_speech("hostileAlliesBandit", -4, id);
                    }
                    else
                    {
                        scr_random_speech("hostileSurfaceAlliesBandit", -4, id);
                    }
                }
            }
            
            if (!is_fake_mage && Pattern == "Mage")
            {
                var _lvl = 0.5 * scr_atr("LVL");
                var _spell_count = 0;
                
                with (o_sklill_category_magic)
                {
                    var _size = array_length(skill);
                    
                    for (var i = 0; i < _size; i++)
                    {
                        with (skill[i])
                        {
                            if (is_open && !is_enemy_skill)
                                _spell_count++;
                        }
                        
                        if (_spell_count > _lvl)
                            break;
                    }
                    
                    if (_spell_count > _lvl)
                    {
                        scr_random_speech("hostileMageBandit", -4, other.id);
                        break;
                    }
                }
            }
        }
        
        if (hostile_voice_tag != "")
        {
            if (faction_key == "Vampire" && instance_exists(o_player))
            {
                if (Tier <= 2)
                {
                    if (scr_instance_exists_in_list(6059, o_player.buffs))
                        scr_random_speech("agroProselyteHost", -4, id);
                    else if (scr_instance_exists_in_list(1857, o_player.buffs))
                        scr_random_speech("agroProselyteDair", -4, id);
                    else if (scr_instance_exists_in_list(2575, o_player.buffs))
                        scr_random_speech("agroProselyteAncestors", -4, id);
                }
            }
            
            scr_random_speech(hostile_voice_tag, -4, id);
        }
        
        scr_stateAttackIndicatorAndSound();
        
        if (path && step && visible)
        {
            if (!object_is_ancestor(object_index, o_Herbivore))
            {
                scr_stop_player();
                
                if (instance_exists(o_player) && !o_player.in_battle)
                {
                    if (object_index == o_bat)
                    {
                        scr_random_speech(interruption_voice_tag, 100, 5376);
                    }
                    else if (scr_atr("Morale") < 50)
                    {
                        scr_random_speech("interruptionLowMorale", 100, 5376);
                    }
                    else
                    {
                        var _voice_tag = interruption_voice_tag;
                        var _player_class = scr_atr("classKey");
                        
                        if (_player_class == "Dervish" && typeID == "human")
                            _voice_tag = "enemyMahir";
                        else if (_player_class == "Beastslayer" && typeID != "beast")
                            _voice_tag = "enemyHilda";
                        
                        if (interruption_voice_tag != _voice_tag && interruption_voice_tag != "interruption" && scr_chance_value(50))
                            _voice_tag = interruption_voice_tag;
                        
                        scr_random_speech(_voice_tag, 100, 5376);
                    }
                    
                    with (o_player)
                        in_battle = true;
                }
            }
        }
    }
    
    scr_stateAttackLogic();
}

function scr_isStateIndicatorVisible(arg0)
{
    var _result = false;
    
    with (arg0)
    {
        var _player_current_vsn = 0;
        var _player_vsn = 0;
        var _is_can_hearing_indicator_show = false;
        var _distance = 999999;
        
        with (o_player)
        {
            if (currentVSN < VSN)
            {
                _is_can_hearing_indicator_show = true;
                _player_current_vsn = currentVSN;
                _player_vsn = VSN;
                _distance = scr_tile_distance(id, other.id);
            }
        }
        
        _result = _distance >= _player_current_vsn && _distance < _player_vsn;
    }
    
    return _result;
}

function scr_isAttackVisualTransitionNeed(arg0)
{
    with (arg0)
    {
        if (state == "npc combat")
            return false;
        
        if (state == "attack")
            return false;
    }
    
    return true;
}

function scr_stateAttackIndicatorAndSound()
{
    scr_stateIndicatorDestroy(id);
    
    if (instance_exists(o_controller) && o_controller.show_agred_state)
    {
        scr_stateIndicatorDestroy(id);
        var _indicator = scr_stateIndicatorCreate(5644, id);
        
        if (scr_isStateIndicatorVisible(id))
            _indicator.isVisibleForce = true;
        
        scr_audio_play_at(alert_snd);
    }
}
