event_inherited();
camera_apply(global.cameraSurface);
draw_tilemap(waterTilemap, 0, 0);

with (c_underwater_decals)
    draw_self();
