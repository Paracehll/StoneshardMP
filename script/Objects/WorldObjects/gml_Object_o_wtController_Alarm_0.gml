instance_create_depth(choose(400, 246, 300) + irandom(40), 0, 0, o_wt);
alarm[0] = room_speed + random(room_speed * 3);

if (scr_chance_value(20))
    alarm[0] = 3;
