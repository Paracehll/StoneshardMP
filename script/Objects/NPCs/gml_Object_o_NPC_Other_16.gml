audio_stop_sound(work_sound);
var _is_stupid_beast = object_is_ancestor(object_index, o_stupid_beast);
var _is_saved_npc = scr_instance_exists_in_list(1913);

if (scr_npc_can_go_ko_over_death(id))
{
    if (state != "KO" || first_move)
    {
        var _is_player_attacker = is_player(last_attacker);
        var _is_crime_noticed = true;
        var _owner = scr_glmap_getOwnerLocation();
        var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        state = "KO";
        
        if (_is_saved_npc)
        {
            var _contract_map = scr_globaltile_dungeon_get("contract_map");
            
            if (_contract_map >= 0)
            {
                scr_dialogue_contract_hostage_mark_rescued(id, false);
                _contract_map = scr_contract_get_map(_contract_map);
                scr_contract_delete(_contract_map, false);
            }
        }
        
        if (!first_move)
        {
            if (scr_caravanPositionGetDistance() == 0)
            {
                ds_map_set(global.caravanDataMap, "horseCooldownTimestamp", scr_timeGetTimestamp());
                ds_map_set(global.caravanDataMap, "horseCooldown", 48);
                
                if (!instance_exists(o_db_caravan_cd_ko))
                    scr_effect_create(8383, 5760);
                
                with (o_db_caravan_cd)
                    instance_destroy();
                
                ds_map_set(global.caravanDataMap, "movementCooldown", 0);
            }
            
            if (_is_player_attacker && scr_isSafeLocation())
            {
                var _is_npc_voice = false;
                
                if (_is_stupid_beast)
                {
                    with (o_NPC)
                    {
                        if (scr_enemy_vision_check(other.id))
                        {
                            _is_npc_voice = true;
                            break;
                        }
                    }
                    
                    if (_is_npc_voice)
                        scr_globalFractionSetCrime(_fraction, scr_globalFraction(_fraction, "Crime Status") + scr_npc_choose_penalty("days"), scr_npc_choose_penalty("reputation"), scr_npc_choose_penalty("penalty"), "murderCattle");
                }
                else
                {
                    scr_globalFractionSetCrime(_fraction, scr_globalFraction(_fraction, "Crime Status") + scr_npc_choose_penalty("days"), scr_npc_choose_penalty("reputation"), scr_npc_choose_penalty("penalty"), "murder");
                    _is_npc_voice = true;
                }
                
                _is_crime_noticed = _is_npc_voice;
                
                if (_is_npc_voice)
                {
                    with (o_NPC)
                    {
                        if (!object_is_ancestor(object_index, o_stupid_beast) && state != "KO" && scr_enemy_vision_check(5376))
                        {
                            scr_random_speech(voice_tag_crimeKill, 100, id, true);
                            break;
                        }
                    }
                }
            }
        }
        
        if (_is_player_attacker && _is_crime_noticed)
        {
            if (_is_stupid_beast)
            {
                if (!scr_villagePanicGet())
                {
                    with (o_npc_guard)
                    {
                        if (state != "KO")
                            scr_stateMoveToPlayer();
                    }
                }
            }
        }
        
        scr_collision_clear(o_controller.newgrid, grid_x, grid_y);
        ds_grid_set(o_controller.posgrid, grid_x, grid_y, -4);
        depth_add = 13;
        alarmPercent = 0;
        sprite_index = ko_sprite;
        
        if (HP < 1)
            HP = 1;
        
        is_life = false;
        
        if (sprite_index == -4)
            sprite_index = __asset_get_index(sprite_get_name(other.default_sprite) + "_ko");
        
        image_speed = 0;
        spr = sprite_index;
        scr_states_off(true);
        
        if (!scr_instance_exists_in_list(5921, buffs))
            scr_effect_create(5921, 1, id, id);
        
        if (!sprite_index)
            instance_destroy();
    }
}
else
{
    event_inherited();
}
