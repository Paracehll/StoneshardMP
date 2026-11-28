function scr_stateAttackLogic()
{
    time_when_player_out_VSN = 0;
    fsm_attack_duration = 0;
    var _is_visual_need = scr_isAttackVisualTransitionNeed(id);
    
    if (state != "attack" && ai_is_on)
    {
        scr_noise_faction_set(faction_key);
        scr_noise_produce(10, grid_x, grid_y);
        scr_noise_faction_reset();
        scr_setside(5376);
        suspicious_text = ds_list_find_value(global.other_hover, 37);
        alarmPercent = 100;
        is_player_enemy = true;
        
        if (_is_visual_need)
            skip_turn = true;
        
        if (instance_exists(o_controller) && o_controller.show_agred_state)
        {
            with (o_music_controller)
            {
                if (!is_battle)
                    event_user(1);
            }
        }
        
        if (object_is_ancestor(object_index, o_bandit_dog_parent) && faction_key == "Brigand")
        {
            scr_skill_change_KD_enemy("Loud_Barking", 5);
        }
        else if (object_index == o_rockeater_queen)
        {
            scr_skill_change_KD_enemy("Summon_the_Hive", 5);
        }
        else if (object_index == o_proselyte_apostle)
        {
            scr_skill_change_KD_enemy("Unholy_Communion", 13);
        }
        else if (object_index == o_proselyte_toller || object_index == o_proselyte_unholy_bell)
        {
            scr_skill_change_KD_enemy("For_Whom_the_Bell_Tolls", 9);
        }
        else if (object_index == o_restless_hero)
        {
            var _kd = (scr_get_value_Dmap("Final_Stand", "max_KD") * Cooldown_Reduction) / 100;
            scr_set_kd("Final_Stand", "KD", _kd + 1, true);
        }
        else if (object_is_ancestor(object_index, o_Bandit))
        {
            var _bombs = ["Throw_Fire_Bomb", "Throw_Acid_Bomb", "Throw_Bee_Bomb"];
            var _length = array_length(_bombs);
            
            for (var i = 0; i < _length; i++)
            {
                var _skill = _bombs[i];
                
                if (!__is_undefined(ds_map_find_value(map_skills, _skill)) && scr_get_value_Dmap(_skill, "KD") == 0)
                    scr_set_kd(_skill, "KD", 5, true);
            }
        }
    }
    
    if (instance_exists(o_player))
    {
        target = o_player.id;
        fsm_player_last_x = target.x;
        fsm_player_last_y = target.y;
    }
    
    state = "attack";
    
    if (object_index == o_harpy && !is_flying)
        scr_enemy_toggle_flight(true);
}
