function scr_alarm_update()
{
    var _alarmShift = 0.1;
    
    if (state == "attack" || state == "alarm" || state == "flee")
        _alarmShift = 0.03;
    
    alarmPercent = max(0, alarmPercent - _alarmShift);
}
