function scr_smoothFastTravel(arg0, arg1, arg2 = true)
{
    var _smoothChanger = scr_smoothRoomChange(arg0, [4], room_speed * 2);
    
    if (_smoothChanger != -4)
    {
        with (instance_create_depth(-50, -50, 0, o_sleepController))
        {
            smoothChanger = _smoothChanger;
            sleepType = 15;
            sleepHours = arg1;
            sleepTimeUpdate = arg2;
        }
    }
}
