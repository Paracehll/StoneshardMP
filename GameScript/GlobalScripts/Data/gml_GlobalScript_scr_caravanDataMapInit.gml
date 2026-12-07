function scr_caravanDataMapInit()
{
    global.caravanUpgradeKeyLast = "N/A";
    global.caravanAppearanceKeyLast = "N/A";
    
    if (global.is_load_game)
    {
        global.caravanDataMap = ds_map_find_value(global.saveDataMap, "caravanDataMap");
        global.caravanUpgradesList = ds_map_find_value(global.caravanDataMap, "upgradesList");
        global.caravanFollowersList = ds_map_find_value(global.caravanDataMap, "followersList");
        global.caravanEventsMap = ds_map_find_value(global.caravanDataMap, "eventsMap");
        global.caravanRoomMap = ds_map_find_value(global.caravanDataMap, "roomMap");
        global.caravanAppearancesMap = ds_map_find_value(global.caravanDataMap, "appearancesMap");
        global.caravanCartPath = ds_map_find_value(global.caravanDataMap, "cartPath");
        global.caravan_events_triggered = ds_map_find_value(global.caravanEventsMap, "caravan_events_triggered");
        global.caravan_scenes_triggered = ds_map_find_value(global.caravanEventsMap, "caravan_scenes_triggered");
        global.caravan_event_active = ds_map_find_value(global.caravanEventsMap, "caravan_event_active");
        global.caravan_event_postponed = ds_map_find_value(global.caravanEventsMap, "caravan_event_postponed");
        scr_caravanAppearancesCompatibility();
        scr_caravanFollowersDataCompatibility();
        
        if (__is_undefined(ds_map_find_value(global.caravanDataMap, "offsetX")))
            ds_map_set(global.caravanDataMap, "offsetX", 0);
        
        if (__is_undefined(ds_map_find_value(global.caravanDataMap, "offsetY")))
            ds_map_set(global.caravanDataMap, "offsetY", 0);
        
        if (__is_undefined(ds_map_find_value(global.caravanDataMap, "deliveryLocationKey")))
            ds_map_set(global.caravanDataMap, "deliveryLocationKey", "N/A");
        
        if (__is_undefined(ds_map_find_value(global.caravanDataMap, "deliveryTimestamp")))
            ds_map_set(global.caravanDataMap, "deliveryTimestamp", 0);
        
        if (__is_undefined(global.caravan_event_postponed))
        {
            global.caravan_event_postponed = __dsDebuggerMapCreate();
            ds_map_add_map(global.caravanEventsMap, "caravan_event_postponed", global.caravan_event_postponed);
        }
        
        if (ds_map_exists(global.caravan_event_active, "payload") && !is_numeric(ds_map_find_value(global.caravan_event_active, "payload")))
            ds_map_set(global.caravan_event_active, "payload", -4);
        
        if (ds_map_exists(global.caravan_event_postponed, "payload") && !is_numeric(ds_map_find_value(global.caravan_event_postponed, "payload")))
            ds_map_set(global.caravan_event_postponed, "payload", -4);
    }
    else
    {
        global.caravanDataMap = __dsDebuggerMapCreate();
        global.caravanUpgradesList = __dsDebuggerListCreate();
        global.caravanFollowersList = __dsDebuggerListCreate();
        global.caravanEventsMap = __dsDebuggerMapCreate();
        global.caravanRoomMap = __dsDebuggerMapCreate();
        global.caravanAppearancesMap = __dsDebuggerMapCreate();
        global.caravan_events_triggered = __dsDebuggerListCreate();
        global.caravan_scenes_triggered = __dsDebuggerListCreate();
        global.caravan_event_active = __dsDebuggerMapCreate();
        global.caravan_event_postponed = __dsDebuggerMapCreate();
        var _upgradesBasicListSize = ds_list_size(global.caravanUpgradesBasicList);
        
        for (var _i = 0; _i < _upgradesBasicListSize; _i++)
            scr_caravanUpgradeOpen(ds_list_find_value(global.caravanUpgradesBasicList, _i), false);
        
        ds_map_add_list(global.caravanDataMap, "upgradesList", global.caravanUpgradesList);
        ds_map_add_list(global.caravanDataMap, "followersList", global.caravanFollowersList);
        ds_map_add_map(global.caravanDataMap, "eventsMap", global.caravanEventsMap);
        ds_map_add_map(global.caravanDataMap, "roomMap", global.caravanRoomMap);
        ds_map_add_map(global.caravanDataMap, "appearancesMap", global.caravanAppearancesMap);
        ds_map_add(global.caravanDataMap, "gridX", -1);
        ds_map_add(global.caravanDataMap, "gridY", -1);
        ds_map_add(global.caravanDataMap, "offsetX", 0);
        ds_map_add(global.caravanDataMap, "offsetY", 0);
        ds_map_add(global.caravanDataMap, "movementCooldown", 0);
        ds_map_add(global.caravanDataMap, "movementCooldownTimestamp", 0);
        ds_map_add(global.caravanDataMap, "horseCooldown", 0);
        ds_map_add(global.caravanDataMap, "horseCooldownTimestamp", 0);
        ds_map_add(global.caravanDataMap, "foragingTimestamp", 0);
        ds_map_add(global.caravanDataMap, "pigeonTimestamp", 0);
        ds_map_add(global.caravanDataMap, "coopTimestamp", 0);
        ds_map_add_list(global.caravanDataMap, "chickenTimestampsList", __dsDebuggerListCreate());
        ds_map_add(global.caravanDataMap, "deliveryLocationKey", "N/A");
        ds_map_add(global.caravanDataMap, "deliveryTimestamp", 0);
        ds_map_add(global.caravanDataMap, "cartPath", -1);
        ds_map_add_list(global.caravanEventsMap, "caravan_events_triggered", global.caravan_events_triggered);
        ds_map_add_list(global.caravanEventsMap, "caravan_scenes_triggered", global.caravan_scenes_triggered);
        ds_map_add_map(global.caravanEventsMap, "caravan_event_active", global.caravan_event_active);
        ds_map_add_map(global.caravanEventsMap, "caravan_event_postponed", global.caravan_event_postponed);
        ds_map_add(global.caravanEventsMap, "caravan_events_timestamp", -1);
        ds_map_add_map(global.saveDataMap, "caravanDataMap", global.caravanDataMap);
    }
}
