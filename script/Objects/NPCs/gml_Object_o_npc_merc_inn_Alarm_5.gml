var _is_execute = false;
var _prisonLocation = scr_glmap_getLocation("OrderPrison");
var _timestamp = scr_globaltile_get("orderPrisonTime", _prisonLocation.x, _prisonLocation.y);

if (_timestamp != -4)
{
    if (scr_timeGetPassed(_timestamp, 3) >= 1)
        _is_execute = true;
}

if (room == r_tavern_SentinelInn1floor)
{
    scr_npc_set_global_info("current_floor", "T1");
    
    if (!scr_dialogue_complete("mercPrisonrReward"))
        scr_npc_set_global_info("is_quest", true);
    else if (_is_execute)
        scr_npc_set_global_info("is_quest", false);
}
else if (room == r_OrderPrisonInside)
{
    if (!scr_instance_exists_in_list(5964) && !_is_execute)
    {
        Effect_Immunity = false;
        scr_injuryChange(id, "rlegs", -100);
        Effect_Immunity = true;
        
        with (scr_instance_exists_in_list(6043))
            instance_destroy();
        
        HP = 2;
    }
    
    if (scr_dialogue_complete("mercPrisonrReward"))
    {
        if (_is_execute)
        {
            instance_destroy_enemy_not_execute();
            exit;
        }
        else
        {
            scr_npc_change_animation(16897);
        }
    }
    else if (_is_execute)
    {
        instance_destroy();
        exit;
    }
    
    scr_npc_set_global_info("is_quest", false);
    scr_npc_set_global_info("current_floor", "S1");
}

event_inherited();
