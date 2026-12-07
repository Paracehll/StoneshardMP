with (o_roomEntitySaver)
    event_perform(ev_alarm, 0);

with (o_caravanSaver)
    event_user(0);

with (o_fogrender)
    event_user(1);

scr_globaltile_timestamp_set(scr_locationRoomGenerateTag(), scr_timeGetTimestamp(), global.locationX, global.locationY);
