event_inherited();
stage++;
event_user(5);

if (!have_duration && global.floor_counter == 0)
    instance_destroy();
