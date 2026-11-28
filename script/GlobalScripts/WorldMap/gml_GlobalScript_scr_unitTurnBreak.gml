function scr_unitTurnBreak()
{
    if (variable_global_exists("__smh_scr_unitTurnBreak"))
    {
        if (global.__smh_scr_unitTurnBreak)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_unitTurnBreak", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    scr_unitTurnNext(-1);
    enemy_iteration = 0;
    lock_movement = false;
    
    with (o_controller)
        event_user(1);
    
    scr_global_turn_end();
    scr_duration_decrese_simple(0.0002, 4783);
    scr_duration_decrese_simple(0.0002, 5523);
    scr_duration_decrese_simple(0.0002, 4782);
    scr_duration_decrese_simple(0.0002, 4785);
    scr_duration_decrese_simple(0.0002, 4789);
    
    with (o_inv_slot)
        event_user(6);
    
    with (o_loot)
        event_user(6);
    
    with (o_skill)
    {
        event_user(6);
        event_user(7);
    }
    
    with (o_skill_ico)
        event_user(6);
    
    with (o_skill_aura_zone)
        event_user(0);
    
    var _enemy_count = 0;
    
    with (o_unit)
    {
        if (is_damage_taken)
            is_damage_taken--;
        
        first_turn = false;
        
        if (is_o_NPC_ancestor || is_o_enemy_ancestor)
        {
            if (!is_simple)
            {
                if (state == "attack")
                    _enemy_count++;
            }
            
            scr_states_duration_dec(id, true);
            
            if (!is_neutral && !is_simple)
                scr_morale_max_update();
            
            if (!is_simple)
            {
                var _damage = -0.5;
                
                if (state != "attack" && state != "npc combat" && state != "threat")
                {
                    _damage = -5;
                    in_battle = 0;
                }
                
                scr_damage_progress_change(_damage);
            }
            
            if (stats_is_change)
            {
                scr_atr_calc(id);
                stats_is_change = false;
            }
            
            if (!is_simple)
                scr_backfire_damage_change(id, 0 + Backfire_Damage_Change, true);
            
            reflection_attacker = -4;
        }
    }
    
    with (o_player)
    {
        event_user(4);
        attack_type = "default";
        var _grid_x = xx div 26;
        var _grid_y = yy div 26;
        
        if ((xPreviousTurn == _grid_x && yPreviousTurn == _grid_y) || !_enemy_count)
            scr_backfire_damage_change(id, -10);
        
        xPreviousTurn = _grid_x;
        yPreviousTurn = _grid_y;
        in_battle = _enemy_count;
        var _damage = -0.5;
        
        if (!in_battle)
            _damage = -5;
        
        scr_damage_progress_change(_damage);
        
        with (o_fogrender)
            event_user(2);
        
        with (o_desecrator)
        {
            if (!isHadDialog && is_visible() && instance_exists(o_player) && scr_tile_distance(id, 5376) <= o_player.VSN)
            {
                scr_dialogue_start("crossroad_chapel_boss_intro");
                scr_camera_set_target(id);
                scr_setside(5376);
                isHadDialog = true;
            }
        }
        
        with (o_wormhole_mark)
            event_user(3);
        
        with (o_runic_boulder)
            event_user(2);
        
        with (o_keeping_distance_mark)
            event_user(1);
        
        with (o_forceful_slam_mark)
        {
            if (duration == 1 && !is_player(owner))
                instance_destroy();
        }
        
        if (stats_is_change)
        {
            scr_atr_calc(id);
            stats_is_change = false;
        }
        
        scr_backfire_damage_change(id, Backfire_Damage_Change, true);
        
        if (turn_done && scr_is_ground_unit(x, y) == 0)
        {
            lock_movement = true;
            
            with (o_enemy)
            {
                x = xx;
                y = yy;
            }
            
            scr_global_turn();
            scr_unitTurnNext(1);
        }
        
        turn_done = false;
        buffs_is_change = false;
        buff_end_turn = false;
    }
    
    with (o_dungeon_contract_controller)
        event_user(0);
    
    with (o_skill_ico)
        event_user(15);
    
    with (o_character_panel)
        event_user(10);
    
    with (o_hoverRender)
        event_user(15);
    
    global.actionsLogTurn++;
}
