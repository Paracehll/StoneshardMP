function scr_global_turn_end()
{
    with (o_duration_skill)
    {
        if (!instance_exists(owner) || (!ds_list_empty(owner.lock_turn) && is_movement) || (!ds_list_empty(owner.lock_spells) && class == "spell") || (!ds_list_empty(owner.lock_skills) && class == "skill"))
        {
            event_user(2);
            instance_destroy();
        }
        else
        {
            if (skill_duration)
                skill_duration--;
            
            if (skill_duration == 0)
                event_user(1);
        }
    }
    
    with (o_aoe_spell_multiturn)
    {
        if (!instance_exists(owner) || (!ds_list_empty(owner.lock_turn) && is_movement) || (!ds_list_empty(owner.lock_spells) && class == "spell") || (!ds_list_empty(owner.lock_skills) && class == "skill"))
        {
            event_user(2);
            instance_destroy();
        }
        else
        {
            if (skill_duration)
                skill_duration--;
            
            if (skill_duration == 0)
                event_user(1);
        }
    }
    
    with (o_vampire_rune)
    {
        if (!instance_exists(owner))
            event_user(0);
    }
    
    with (o_sign_of_darkness)
    {
        if (!instance_exists(owner))
            event_user(0);
    }
    
    with (collision_circle(x, y, 10, o_cutscene_start_trigger, 0, 0))
        event_user(0);
    
    with (o_explosion)
        event_user(1);
    
    with (o_trail_enemy)
        event_user(0);
    
    with (o_npc_dialogue_trigger)
        event_user(7);
    
    with (o_player)
        scr_dialogue_proximity_activation_check_turn();
    
    with (o_player_speech_emitter)
        event_user(0);
    
    with (o_player_observer)
        is_turn = true;
    
    with (o_enemy_death_observer)
        event_user(0);
    
    with (c_tile_mark)
        scr_tile_mark_turn();
    
    with (o_crawler_egg_parent)
        event_user(2);
    
    if (scr_villagePanicGet())
    {
        var _all_is_neutral = true;
        
        with (o_NPC)
        {
            if (!is_neutral && state != "KO")
                _all_is_neutral = false;
        }
        
        if (_all_is_neutral)
            scr_villagePanicOff();
    }
    
    with (o_enemy)
        is_turn_swap = true;
    
    with (o_BlackTablet_ritual_controller)
        event_user(2);
    
    with (o_npc_attack_warning_trigger)
        event_user(0);
    
    scr_light_actualize();
}
