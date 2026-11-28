is_counterattack = false;
var _time = 6;
alarm[0] = _time;

if (!global.contrattack)
    scr_unitTurnNext(scr_unitTurnGetTime() + _time);
