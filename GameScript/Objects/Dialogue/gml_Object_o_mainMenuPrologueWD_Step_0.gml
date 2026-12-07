spd = lerp(spd, spdMax, 0.2);
y += spd;

if (y >= (global.cameraHeight + sprite_height))
    instance_destroy();
