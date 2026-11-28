draw_self();

if (drawText)
{
    scr_drawText(x + (image_xscale / 2), y + (image_yscale / 2), text, 16777215, 1, 1, global.f_digits, 0.5, textAlpha);
    
    if (!maxAlpha)
    {
        if (alarm[0])
        {
            var _alarm = roomStartAlarm - alarm[0];
            var _alarmOffset = 20;
            var _alarmPart = (roomStartAlarm - (_alarmOffset * 2)) / 4;
            var _alarmStart = _alarmOffset;
            var _alarmEnd = roomStartAlarm - _alarmOffset;
            var _alarmIN = _alarmPart + _alarmOffset;
            var _alarmOUT = roomStartAlarm - _alarmPart - _alarmOffset;
            
            if (_alarm >= _alarmStart && _alarm <= _alarmIN)
                textAlpha = (_alarm - _alarmOffset) / _alarmPart;
            else if (_alarm <= _alarmEnd && _alarm >= _alarmOUT)
                textAlpha = (_alarmEnd - _alarm) / _alarmPart;
        }
    }
}
