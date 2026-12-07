event_inherited();

if (roomEntityIsLoaded)
    exit;

scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);
scr_enemy_create(x + 26, y, choose(845, 9607, 2531));
scr_enemy_create(x + 26, y, choose(2396, 3702, 7499));
scr_locationRoomEntityInitDataResetPrevious();
