if (alarm[0] == -1)
{
    var _alarmDelay = -1;
    
    with (smoothChanger)
    {
        if (alarmsStarted && alarm[0] == -1)
        {
            _alarmDelay = floor(alarm[1] / 2);
            __show_debug_message("[SLEEP CONTROLLER] ALARM STARTED (" + string(_alarmDelay) + ")");
        }
    }
    
    alarm[0] = _alarmDelay;
}
