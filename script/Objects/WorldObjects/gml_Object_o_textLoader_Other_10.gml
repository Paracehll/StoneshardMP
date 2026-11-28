var _timer = get_timer();
event_user(15);
number++;

if (number > numberMax)
    instance_destroy();
else
    alarm[0] = alarmDelay + floor((get_timer() - _timer) / 50000);
