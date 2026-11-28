function scr_npc_disorder(arg0 = undefined)
{
    if (global.floor_counter != 0)
        return false;
    
    if (scr_getAgredMobsCount() && !object_is_ancestor(object_index, o_villageDoorsEnter))
        return false;
    
    var _npc = scr_instance_nearest_npc_smart(arg0);
    
    if (_npc)
    {
        var _owner = scr_glmap_getOwnerLocation();
        var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
        scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 1, -100, 100, "violation");
        
        with (o_NPC)
            event_user(7);
        
        with (_npc)
        {
            if (!is_simple)
                scr_random_speech(voice_tag_crimeAlarm, 100, _npc, true);
            
            if (is_player_barking_crime)
            {
                scr_stateIdle();
                scr_update_FSM_NPC();
                skill = "Loud_Barking";
                target = 5376;
                scr_enemy_cast_spell();
            }
        }
        
        with (o_npc_guard)
        {
            if (is_neutral && state != "transition")
            {
                state = "idle";
                scr_update_FSM_NPC();
                scr_setside(5376);
                scr_stateMoveToPlayer();
            }
        }
    }
}
