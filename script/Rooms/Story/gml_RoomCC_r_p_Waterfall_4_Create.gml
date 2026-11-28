alarm[1] = irandom(room_speed) + 60;
particle_fall_object = 12028;
particle_fall_chance = 10;

if (scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag()))
    instance_destroy();
