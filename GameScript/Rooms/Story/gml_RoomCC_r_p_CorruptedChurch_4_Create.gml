alarm[1] = room_speed * 4;
particle_fall_object = 12147;
particle_fall_chance = 20;

if (scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag()))
    instance_destroy();
