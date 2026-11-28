light = lerp(light, ds_map_find_value(global.weatherDataMap, "active") * 0.2, 0.05);

if (light > 0)
    draw_sprite_ext(s_point, 0, global.cameraX, global.cameraY, global.cameraWidth, global.cameraHeight, 0, c_black, light);

if (diss > 0)
    draw_sprite_ext(s_point, 0, global.cameraX, global.cameraY, global.cameraWidth, global.cameraHeight, 0, c_white, diss);

diss /= 1.9;
