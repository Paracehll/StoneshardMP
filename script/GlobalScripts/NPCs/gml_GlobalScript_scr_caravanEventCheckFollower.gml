function scr_caravanEventCheckFollower()
{
    if (!ds_map_empty(global.caravan_event_active))
    {
        var _id = ds_map_find_value(global.caravan_event_active, "id");
        var _event_data = ds_map_find_value(global.caravan_events_database, _id);
        var _npc_key = ds_map_find_value(_event_data, "follower");
        return _npc_key == object_get_name(object_index);
    }
}
