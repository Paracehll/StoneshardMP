event_inherited();
scr_npc_change_sprite_idle();

if (scr_caravanPositionGetDistance() == 0)
{
    var _caravan_event_timestamp = ds_map_find_value_ext(global.caravanEventsMap, "caravan_events_timestamp", -1);
    
    if (_caravan_event_timestamp == -1)
        ds_map_set(global.caravanEventsMap, "caravan_events_timestamp", scr_timeGetTimestamp());
    
    scr_npc_lines_caravan_verrenComm_check_trigger();
    
    if (!instance_exists(o_npc_caravan_event_controller))
        instance_create_depth(0, 0, 0, o_npc_caravan_event_controller);
}
