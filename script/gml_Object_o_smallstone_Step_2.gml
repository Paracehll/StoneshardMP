event_inherited();

if (place_meeting(x, y, c_pinesprite))
    instance_destroy();
else if (place_meeting(x, y, c_snowsprite))
    instance_destroy();
