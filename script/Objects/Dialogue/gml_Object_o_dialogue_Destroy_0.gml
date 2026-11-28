event_inherited();
debug_print("Dialogue destroyed. Topic:", topic);

with (o_unit_state_indicator_dialog)
    instance_destroy();

instance_destroy(blockGUI);

with (o_skill)
    alarm[10] = 5;

with (o_floor_target)
{
    alarm[2] = 5;
    alarm[0] = 1;
}

with (o_player)
    lock_movement = false;

if (instance_exists(o_player) && !instance_exists(o_trade_inventory))
    scr_camera_set_target(5376);

if (!is_monologue)
    scr_global_turn();

if (dialogue_ended)
{
    var _root = scr_dialogue_get_root_name();
    scr_dialogue_set_first_talk(true);
    
    if (scr_is_cutscene())
        scr_cutscene_stop();
}

if (instance_is(owner, 4603))
{
    scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_FindOdar", 1);
    
    if (!scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Contracts"))
        scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Contracts", 0);
}

scr_dialogue_reward_discard_globals();
scr_dialogue_flow_abrupt_voiceover();

if (!(0 || global.playerGridX == -4))
{
    if (instance_is(owner, 4563) && scr_caravanEventExists() && scr_caravanPositionGetDistance() == 0)
    {
        var _event_id = ds_map_find_value(global.caravan_event_active, "id");
        var _is_event_actor = false;
        
        if (scr_caravanEventDataGet("follower") == object_get_name(owner.object_index))
        {
            _is_event_actor = true;
        }
        else
        {
            var _additional_actor = scr_caravanEventGetAdditionalActor(_event_id);
            
            if (is_array(_additional_actor) && instance_is(owner, _additional_actor[1]))
                _is_event_actor = true;
        }
        
        if (_is_event_actor)
        {
            if (scr_caravanEventDataGet("duration") == -4)
            {
                var _dialogue_id = scr_dialogue_get_root_name();
                var _event_dialogue_disabled = ds_map_find_value(global.caravan_event_active, "dialogue_disabled");
                
                if (_dialogue_id == _event_id && !_event_dialogue_disabled)
                {
                    scr_caravanEventDelete();
                    
                    with (o_NPC)
                    {
                        with (target)
                        {
                            if (animation_speech_key == "scene_generic")
                                animation_speech_key = "";
                        }
                    }
                }
            }
            else if (ds_map_find_value(global.caravan_event_active, "is_swapped"))
            {
                scr_caravanEventPostponedSwapBack();
            }
        }
    }
}

with (o_bottompanel)
    event_perform(ev_step, ev_step_begin);
