event_inherited();
name = "";
number = 0;
can_change = true;

if (string_count("_rot", object_get_name(object_index)) != 0)
    can_change = false;

image_speed = 0;
plate = -4;
alarm[3] = 1;
