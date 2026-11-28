var _timestamp = scr_globaltile_timestamp_get(scr_locationRoomGenerateTag(), global.playerGridX, global.playerGridY);

if (instance_exists(o_dungeon_controller) && _timestamp == -1)
    _timestamp = scr_timeGetTimestampRewind(scr_timeGetTimestamp(), -15, 1);

if (_timestamp != -1)
    turnsPassed = max(0, scr_timeGetPassed(_timestamp) * 2);

var _sleepHours = scr_globaltile_get("sleepHours", global.playerGridX, global.playerGridY, -1);

if (_sleepHours != -1)
{
    scr_globaltile_delete("sleepHours");
    turnsPassed = max(turnsPassed, _sleepHours * 120);
}

if (instance_exists(o_BlackTablet_ritual_controller))
{
    var _num = scr_globaltile_get("quest_turn_counter");
    
    if (_num > 0)
    {
        turnsPassed = max(turnsPassed, _num);
        
        if (_num >= 20)
        {
            scr_npc_lines_black_tablet_kill_npcs(false, true);
            scr_npc_lines_black_tablet_ritual_failure(true, true);
            scr_npc_lines_black_tablet_pick_tablet_stage();
        }
        
        scr_globaltile_delete("quest_turn_counter");
    }
}

absoluteDifference = turnsPassed;

if (turnsPassed > 0)
{
    global.Upspeed = true;
    turnsToEnd = min(40, turnsPassed);
    
    with (o_NPC)
    {
        if (!is_simple)
        {
            scr_npc_set_global_info("transfer_delay", other.turnsToEnd + scr_npc_get_global_info("transfer_delay"));
            new_room_turns = scr_npc_get_global_info("new_room_turns");
            
            if (new_room_turns == 0)
                new_room_turns = other.turnsToEnd;
        }
    }
    
    with (o_enemy)
        scr_stateEntranceRewind();
    
    scr_collision_add(o_controller.newgrid, x / 26, y / 26);
    alarm[0] = turnsToEnd;
}
else
{
    event_perform(ev_alarm, 0);
}
