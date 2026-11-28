for (var _i = 0; _i < eventsArrayLength; _i++)
    event_user(eventsArray[_i]);

__show_debug_message("[SMOOTH CHANGER, ALARM 1] EVENTS CALLED");

if (roomNext == -4)
{
    with (o_cullingController)
        event_user(1);
    
    with (overlay)
        event_perform(ev_other, ev_room_start);
    
    __show_debug_message("[SMOOTH CHANGER, ALARM 1] CULLING ACTIVATED");
}
else
{
    room_goto(roomNext);
    __show_debug_message("[SMOOTH CHANGER, ALARM 1] ROOM GOTO");
}

instance_destroy();
