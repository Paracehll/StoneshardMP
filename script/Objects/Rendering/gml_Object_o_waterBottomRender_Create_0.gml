event_inherited();
waterLayer = layer_create(0);
waterTilemap = layer_tilemap_create(waterLayer, 0, 0, 15, room_width div 26, room_height div 26);
tilemap_clear(waterTilemap, 0);
layer_set_visible(waterLayer, false);
alarm[0] = 10;
