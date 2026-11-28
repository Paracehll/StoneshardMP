if (!alarmsStarted && (!instance_exists(overlay) || overlay.image_alpha == 1))
{
    if (instance_exists(o_cullingController))
    {
        alarm[0] = cullingDelay;
        __show_debug_message("[SMOOTH CHANGER, END STEP] CULLING (" + string(alarm[0]) + ") ALARM STARTED");
        
        if (eventsDelay == -1)
            alarm[1] = cullingDelay * 2;
        else
            alarm[1] = (cullingDelay * 2) + eventsDelay;
        
        __show_debug_message("[SMOOTH CHANGER, END STEP] EVENTS (" + string(alarm[1]) + ") ALARM STARTED");
    }
    else
    {
        __show_debug_message("[SMOOTH CHANGER, END STEP] EVENTS (" + string(eventsDelay) + ") ALARM STARTED");
        
        if (eventsDelay == -1)
            event_perform(ev_alarm, 1);
        else
            alarm[1] = eventsDelay;
    }
    
    alarmsStarted = true;
}
