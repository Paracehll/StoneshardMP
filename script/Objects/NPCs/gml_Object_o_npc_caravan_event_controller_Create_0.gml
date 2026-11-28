var _timestamp = scr_timeGetTimestamp();
seed = (global.seed + (_timestamp * 48271)) % 2147483647;
event_user(0);
