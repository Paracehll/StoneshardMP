function scr_stateTheat()
{
    if (state != "threat")
    {
        if (scr_is_in_dungeon())
        {
            var _in_cave = false;
            
            with (o_dungeon_controller)
            {
                if (settings.DungeonType == "Cave")
                    _in_cave = true;
            }
            
            if (_in_cave)
            {
                if (is_array(threat_sound_array))
                {
                    if (array_length(threat_sound_array) > 2)
                        scr_audio_play_at(threat_sound_array[2]);
                }
                
                if (is_player(target))
                    scr_stateAttack();
                else
                    scr_stateNPCCombat();
                
                exit;
            }
        }
        
        if (is_threated_at_player)
        {
            scr_stateAttack();
            exit;
        }
        
        scr_stateIndicatorDestroy(id);
        var _indicator = scr_stateIndicatorCreate(5642, id);
        
        if (scr_isStateIndicatorVisible(id))
            _indicator.isVisibleForce = true;
        
        if (scr_actionsLogVisible())
            scr_actionsLog("threat", [scr_actionsLogGetName(id)]);
        
        scr_enemy_stop_animation();
        
        if (is_player(target))
            scr_stop_player();
        
        if (is_threat_priority_add)
        {
            scr_enemy_target_priority_add(target, 30);
            is_threat_priority_add = false;
        }
        
        threat_delay = threat_delay_max;
        
        if (object_index == o_harpy)
            image_speed = 0;
    }
    
    suspicious_text = ds_list_find_value(global.other_hover, 60);
    state = "threat";
}
