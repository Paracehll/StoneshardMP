event_inherited();
diss = 0;

if (scr_isSafeLocation())
    is_lock = true;

if (instance_exists(o_controller))
{
    if (o_controller.inhouse)
        is_lock = false;
}

is_crime_door = false;
alarm[0] = 10;
always_open = false;
snd = 2127;
speech_key = "door_barred";
