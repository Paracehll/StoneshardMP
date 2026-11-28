function scr_stateFlee()
{
    morale_value = 0;
    
    if (state != "flee")
    {
        if (state == "attack")
            is_flee_from_attack = true;
        
        scr_unit_flee_morale();
        is_flee_target_exit = false;
        time_to_idle_from_flee = 10;
        
        if (object_index != o_bandit_banneret)
        {
            with (o_bandit_banneret)
            {
                if (scr_enemy_vision_check(other.id))
                    scr_skill_change_KD_enemy("Raise_the_Banner", -10);
            }
        }
        
        if (scr_is_prey_animal())
        {
            var _target = target;
            
            if (instance_exists(_target))
            {
                if (object_is_ancestor(_target.object_index, o_unit))
                    scr_enemy_target_priority_add(_target, 30);
            }
        }
        
        if (faction_key == "Brigand")
        {
            if (instance_exists(target) && variable_instance_exists(target, "typeID") && target.typeID != "beast" && scr_enemy_find_ally_target(false, false, VSN, true))
                scr_random_speech("retreatAlliesBandit", -4, id);
            else
                scr_random_speech("retreatBandit", -4, id);
        }
        
        if (scr_actionsLogVisible())
        {
            scr_random_speech(retreat_voice_tag, 100, id);
            scr_actionsLog("flee", [scr_actionsLogGetName(id)]);
        }
        
        scr_stateIndicatorDestroy(id);
        state = "flee";
        var _fleeStateCounter = 0;
        
        with (o_enemy)
        {
            if (state == "flee" && visible)
            {
                if (!object_is_ancestor(id.object_index, o_Herbivore))
                    _fleeStateCounter++;
            }
        }
        
        if (_fleeStateCounter >= 4)
            scr_steam_achivment("The_Only_Thing_They_Fear_Is_You");
        
        var _is_prey_animal = false;
        
        if (array_indexof(flee_array, "Player") != -1)
            _is_prey_animal = true;
        
        if (object_index == o_npc_witch)
        {
            HP = 0;
            ai_is_on = false;
        }
        else if (instance_exists(o_controller) && o_controller.show_agred_state)
        {
            with (scr_stateIndicatorCreate(5646, id))
                is_prey_animal = _is_prey_animal;
        }
        
        suspicious_text = ds_list_find_value(global.other_hover, 59);
    }
}
