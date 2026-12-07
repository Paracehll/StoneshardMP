var _globalData = scr_npc_get_global_data(id_name, village_xy[0], village_xy[1]);

if (jailed_spr == -4)
    jailed_spr = __asset_get_index(sprite_get_name(idle_spr) + "_jailed");

if (state == "jailed")
    scr_npc_change_sprite_idle(jailed_spr);

if (!instance_exists(o_db_crime) && instance_exists(o_player))
{
    if (scr_villagePanicGet())
        scr_villagePanicOff();
}

if (_globalData != -4)
{
    time_period = scr_npc_get_global_info("current_time", _globalData);
    var _current_floor = scr_npc_get_global_info("current_floor", _globalData);
    
    if (scr_npc_get_global_info("is_quest", _globalData) && scr_npc_get_global_info("hostage_substate", _globalData, -4) != -4)
        substate = scr_npc_get_global_info("hostage_substate", _globalData, -4);
    
    if (!instance_is(id, 831))
    {
        if (!scr_npc_get_global_info("is_quest", _globalData) && state != "move_to_exit")
        {
            with (scr_instance_exists_in_list(5925))
                instance_destroy();
            
            if (myfloor_counter != _current_floor && ai_is_on)
            {
                scr_invis_enable_npc(false);
                
                if (is_sleeping)
                    event_user(7);
            }
        }
        else if (scr_globaltile_dungeon_get("NPC_Type") == object_get_name(object_index))
        {
            with (o_trap)
                ds_list_add(other.trap_found_list, id);
            
            if (global.floor_counter == 0)
            {
                dialog_id = "npc_contract_prisoner_surface";
                
                if (scr_npc_get_global_info("hostage_substate", _globalData, -4) != -4)
                {
                    scr_npc_delete_global_info("hostage_substate", _globalData);
                    substate = "waiting";
                }
            }
        }
    }
    
    if (global.floor_counter == 0)
        scr_npc_restock();
    
    if (state == "flee" && myfloor_counter == _current_floor)
    {
        if (image_yscale == 0)
            scr_invis_disable_npc();
        
        scr_stateFlee();
        is_neutral = false;
    }
    else if (state == "flee")
    {
        state = "transition";
    }
    
    if (scr_dialogue_contract_hostage_check_rescued(id))
    {
        variable_struct_set(self, "__pre_hostage_line_voice_tag", voice_tag);
        voice_tag = "hostage_gratitude";
    }
}
else if (state == "flee")
{
    scr_stateFlee();
    is_neutral = false;
}

if (state == "KO" && first_move)
{
    event_user(6);
}
else if (is_neutral)
{
    event_user(0);
}
else if (fight_sprite != -4)
{
    if (instance_exists(o_db_dark))
        scr_enemy_toggle_torch(false);
    
    scr_npc_change_sprite_idle(fight_sprite);
}

if (is_neutral)
{
    if (state != "KO" && state != "transition")
    {
        var _owner = scr_glmap_getOwnerLocation();
        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        
        if (scr_villagePanicGet() && scr_globalFraction(_faction, "Crime Status") >= 7)
            scr_npc_transition_to_enemy();
    }
}
else if (!instance_exists(o_db_crime) && scr_globaltile_get("has_crime") && instance_exists(o_player))
{
    scr_villagePanicOff();
}

if (rumors && scr_npc_get_global_info("rumors_generate"))
{
    var _tier_key = scr_globaltile_reputation_get_tier();
    var _chance = 0;
    
    if (_tier_key == "amity")
        _chance = 10;
    else if (_tier_key == "benevolence")
        _chance = 20;
    else if (_tier_key == "indifference")
        _chance = 30;
    else if (_tier_key == "resentment")
        _chance = 50;
    else if (_tier_key == "hatred")
        _chance = 100;
    
    if (scr_chance_value(_chance))
        paidRumor = true;
}

if (scr_globaltile_situation_exists("nightmares"))
{
    if (!scr_instance_exists_in_list(5154))
        scr_effect_create(5154, -4, id, id);
}
else
{
    with (scr_instance_exists_in_list(5154))
        instance_destroy();
}

var _global_floor = scr_npc_get_global_info("floor_counter", -4, -4);

if (scr_instance_exists_in_list(1913))
{
    if (_global_floor != -4)
    {
        if (global.floor_counter != _global_floor)
            instance_destroy_enemy_not_execute();
    }
    else if (global.floor_counter == 0 && !scr_globaltile_dungeon_get("has_contract"))
    {
        if (scr_globaltile_dungeon_get("NPC_Type") == object_get_name(object_index))
            instance_destroy_enemy_not_execute();
    }
}
else if (global.floor_counter > 0 && _global_floor != -4 && !scr_instance_exists_in_list(1913))
{
    instance_destroy_enemy_not_execute();
}

scr_npc_animation_animation_try_activate();
